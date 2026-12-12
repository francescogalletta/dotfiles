#!/usr/bin/env bash
set -uo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

bold="\033[1m"
dim="\033[2m"
green="\033[0;32m"
red="\033[0;31m"
reset="\033[0m"

pass_count=0
fail_count=0

pass() { echo -e "  ✅  $1"; ((pass_count++)); }
fail() { echo -e "  ❌  $1  ${red}${2}${reset}"; ((fail_count++)); }

check() {
  local label="$1"; shift
  local output
  if output=$("$@" 2>&1); then
    pass "$label"
  else
    fail "$label" "$(echo "$output" | tail -3)"
  fi
}

echo ""
echo -e "  ${bold}dotfiles tests${reset}"
echo -e "  ${dim}─────────────────────────────────${reset}"
echo ""

# ─── Shell syntax ───────────────────────────────────────
# Every tracked script, discovered rather than listed, so a new one is covered
# the moment it is committed. The shebang picks the parser.
check "zsh -n zshrc"       zsh -n "$DOTFILES/zshrc"
check "zsh -n zprofile"    zsh -n "$DOTFILES/zprofile"
while IFS= read -r sh_file; do
  case "$(head -1 "$DOTFILES/$sh_file")" in
    *zsh*) check "zsh -n $sh_file"  zsh -n "$DOTFILES/$sh_file" ;;
    *)     check "bash -n $sh_file" bash -n "$DOTFILES/$sh_file" ;;
  esac
done < <(git -C "$DOTFILES" ls-files '*.sh')

# ─── links.map → LINKS array ────────────────────────────
# Asserted row by row against the map, never against a count: a literal "at
# least 15" went stale when tmux was retired (ADR-034) and failed only in CI,
# where no guarded row (zed) padded the total. Every unguarded macOS row
# must reach LINKS with its exact destination, and every row's source must exist
# in the repo.
links_match_map() {
  local src label guard mac win bad=0
  DOTFILES="$DOTFILES" source "$DOTFILES/links.sh"
  local have=" ${LINKS[*]} "
  while IFS='|' read -r src label guard mac win; do
    src=$(_trim "$src"); label=$(_trim "$label"); guard=$(_trim "$guard"); mac=$(_trim "$mac")
    if [ ! -e "$DOTFILES/$src" ]; then
      echo "missing source: $src"; bad=1
    fi
    [ "$guard" = "-" ] && [ "$mac" != "-" ] || continue
    case "$have" in
      *" $src:${mac/#\~/$HOME}:$label "*) ;;
      *) echo "not in LINKS: $src"; bad=1 ;;
    esac
  done < <(grep -vE '^[[:space:]]*(#|$)' "$DOTFILES/links.map")
  return "$bad"
}
check "links.sh builds LINKS from links.map" links_match_map
# The claude guard: env var wins, then the remembered ~/.gitconfig.local answer,
# then (interactive sync/install only) a prompt, else link. Everything here runs
# against a scratch $HOME with stdin from /dev/null, so this machine's own flag
# can't sway it and nothing can block on a prompt.
claude_guard() {
  local tmp n_rows bad=0
  tmp=$(mktemp -d)
  n_rows=$(grep -vE '^[[:space:]]*(#|$)' "$DOTFILES/links.map" | awk -F'|' '$3 ~ /^ *claude *$/' | wc -l | tr -d ' ')
  [ "$n_rows" -gt 0 ] || { echo "no claude-guarded rows in links.map"; return 1; }
  # $1 = DOTFILES_SKIP_CLAUDE ("" = unset), $2 = dotfiles.skipClaude ("" = unset),
  # $3 = LINKS_PROMPT; prints how many Claude rows reach LINKS
  claude_links() (
    HOME="$tmp"; rm -f "$tmp/.gitconfig.local"
    [ -n "$2" ] && git config --file "$tmp/.gitconfig.local" dotfiles.skipClaude "$2"
    if [ -n "$1" ]; then DOTFILES_SKIP_CLAUDE="$1"; else unset DOTFILES_SKIP_CLAUDE; fi
    LINKS_PROMPT="$3" source "$DOTFILES/links.sh" </dev/null
    printf '%s\n' "${LINKS[@]}" | grep -cE '^(CLAUDE\.md|config/claude/)'
  )
  expect() { local want="$1" why="$2"; shift 2
    local got; got=$(claude_links "$@")
    [ "$got" = "$want" ] || { echo "$why: $got of $n_rows linked, want $want"; bad=1; }
  }
  expect "$n_rows" "no env, no flag, no TTY"           ""  ""     ""
  expect "$n_rows" "no env, no flag, LINKS_PROMPT=1 without TTY" "" "" 1
  expect 0         "DOTFILES_SKIP_CLAUDE=1"            1   ""     1
  expect "$n_rows" "DOTFILES_SKIP_CLAUDE=0"            0   ""     1
  expect 0         "flag true"                         ""  true   1
  expect "$n_rows" "flag false"                        ""  false  1
  expect 0         "env 1 over flag false"             1   false  1
  expect "$n_rows" "env 0 over flag true"              0   true   1
  rm -rf "$tmp"
  return "$bad"
}
check "links.sh claude guard (env > flag > non-TTY default links)" claude_guard

# The prompt itself, driven through stdin: Enter/y link, n skips once, and
# always/never persist the answer that the guard reads on the next run.
claude_prompt_answers() {
  local tmp bad=0
  tmp=$(mktemp -d)
  answer() (  # $1 = what the user types; prints rc and the stored flag
    HOME="$tmp"; rm -f "$tmp/.gitconfig.local"
    source "$DOTFILES/links.sh" </dev/null
    printf '%s\n' "$1" | _claude_prompt 2>/dev/null; rc=$?
    echo "$rc:$(git config --file "$tmp/.gitconfig.local" dotfiles.skipClaude)"
  )
  local in want got
  for in in "|0:" "y|0:" "Y|0:" "n|1:" "always|0:false" "never|1:true" "huh
y|0:"; do
    want=${in##*|}; got=$(answer "${in%|*}")
    [ "$got" = "$want" ] || { echo "answer '${in%|*}': got $got, want $want"; bad=1; }
  done
  rm -rf "$tmp"
  return "$bad"
}
check "links.sh claude prompt answers (y/n/always/never)" claude_prompt_answers
check "links.map rows have 5 columns" bash -c \
  "[ \$(grep -vE '^[[:space:]]*(#|\$)' '$DOTFILES/links.map' | awk -F'|' 'NF != 5' | wc -l) -eq 0 ]"

# No broken symlink should point into the repo. One that does is a fossil of a
# retired links.map row (tmux, ADR-034) that sync.sh's prune pass exists to
# remove — so a survivor means either a retired config left an orphan or sync
# hasn't run. Empty in CI (no managed symlinks under $HOME there) and on any
# synced machine, so it never false-fails; it catches drift on this one.
no_orphan_links() {
  local link found=0
  while IFS= read -r link; do
    [ -e "$link" ] && continue
    case "$(readlink "$link")" in
      "$DOTFILES"/*) echo "orphan: ${link/#$HOME/~}" >&2; found=1;;
    esac
  done < <(
    find "$HOME" -maxdepth 1 -type l 2>/dev/null
    find "$HOME/.config" "$HOME/.warp" "$HOME/.codex" "$HOME/.claude" \
      -maxdepth 4 -type l 2>/dev/null
  )
  return "$found"
}
check "no orphaned dotfiles symlinks" no_orphan_links

# ─── Raycast script commands ────────────────────────────
# Raycast silently ignores a script missing its required metadata or the
# executable bit, so both are worth asserting rather than discovering in the UI.
for rc_script in "$DOTFILES"/config/raycast/scripts/*.sh; do
  [ -f "$rc_script" ] || continue
  rc_name=$(basename "$rc_script")
  check "raycast/$rc_name (executable)" test -x "$rc_script"
  check "raycast/$rc_name (metadata)" bash -c "
    for key in schemaVersion title mode; do
      grep -q \"@raycast.\$key\" '$rc_script' || { echo \"missing @raycast.\$key\"; exit 1; }
    done"
done

# Tables must reach fullOutput as aligned columns; fullOutput renders ANSI but
# not markdown, so a leaked pipe, backtick or asterisk means the formatter
# regressed. The alignment check earns its keep because macOS awk measures in
# bytes: add a modifier glyph the renderer's dwidth() doesn't know and every
# column below it silently shifts left.
SHOW_SHORTCUTS="$DOTFILES/config/raycast/scripts/show-shortcuts.sh"
# Render against whichever sheet exists; with none there is nothing to render.
SAMPLE_SHEET=$(for f in "$DOTFILES"/config/*/CHEATSHEET.md "$DOTFILES"/config/raycast/shortcuts/*.md; do
  [ -f "$f" ] || continue
  case "$f" in (*/CHEATSHEET.md) basename "$(dirname "$f")" ;; (*) basename "$f" .md ;; esac
  break
done)
if [ -x "$SHOW_SHORTCUTS" ] && [ -n "$SAMPLE_SHEET" ]; then
  check "raycast/show-shortcuts renders without markdown syntax" bash -c \
    "! '$SHOW_SHORTCUTS' '$SAMPLE_SHEET' | grep -qE '\||\`|\*\*'"
  # Kept as a function so the perl stays in one pair of single quotes; nesting it
  # inside check's bash -c means escaping every $ and getting a false failure.
  aligned_columns() {
    "$SHOW_SHORTCUTS" "$SAMPLE_SHEET" | perl -CSD -e '
      my ($min, $max, $bad);
      sub close_block {
        $bad++ if defined $min && $min != $max;
        undef $min; undef $max;
      }
      while (my $line = <STDIN>) {
        $line =~ s/\e\[[0-9;]*m//g;
        if ($line =~ /^  (\S.*?)(\s{2,})\S/) {
          my $col = length($1) + length($2);
          $min = $col if !defined $min || $col < $min;
          $max = $col if !defined $max || $col > $max;
        } elsif ($line =~ /^\s*$/) {
          close_block();
        }
      }
      close_block();
      exit($bad ? 1 : 0);
    '
  }
  check "raycast/show-shortcuts aligns each table's key column" aligned_columns
fi

# ─── Zed JSONC ──────────────────────────────────────────
for zed_path in "$DOTFILES"/config/zed/*.json; do
  [ -f "$zed_path" ] || continue
  zed_file=$(basename "$zed_path")
  check "zed/$zed_file" bash -c "perl -0pe 's|//[^\n]*||g; s/,(\s*[}\]])/\$1/g' \"$zed_path\" | jq empty"
done

# ─── Zed file-association helper ────────────────────────
# ide.sh only reaches this on a machine with Zed.app, so a syntax error would
# otherwise surface as a failed install step rather than a failed test.
if command -v swiftc &>/dev/null; then
  check "zed/set-default-app.swift (syntax)" swiftc -parse "$DOTFILES/config/zed/set-default-app.swift"
else
  echo -e "  ${dim}⏭️   zed/set-default-app.swift  (swiftc not found)${reset}"
fi

# ─── Zed deprecated actions ─────────────────────────────
# Zed auto-migrates deprecated actions by writing through symlinks,
# causing uncommitted changes in the repo. Catch them here.
DEPRECATED_ACTIONS="ActivatePrevItem|ActivatePaneInDirection"
if [ -f "$DOTFILES/config/zed/keymap.json" ]; then
  check "zed/keymap (no deprecated actions)" bash -c \
    "! grep -qE '$DEPRECATED_ACTIONS' '$DOTFILES/config/zed/keymap.json'"
fi

# ─── Ghostty config ─────────────────────────────────────
if command -v ghostty &>/dev/null; then
  check "ghostty config" ghostty +validate-config
else
  echo -e "  ${dim}⏭️   ghostty config  (ghostty not found)${reset}"
fi

# ─── Warp theme YAML ──────────────────────────────────
if command -v yq &>/dev/null; then
  for theme_file in "$DOTFILES"/config/warp/themes/*.yaml; do
    [ -f "$theme_file" ] || continue
    name=$(basename "$theme_file")
    check "warp/themes/$name (syntax)" yq eval '.' "$theme_file"
    # Validate required keys
    check "warp/themes/$name (keys)" bash -c "
      for key in accent background foreground details; do
        val=\$(yq eval \".\$key\" \"$theme_file\")
        if [ \"\$val\" = \"null\" ]; then
          echo \"missing required key: \$key\"
          exit 1
        fi
      done
    "
  done
else
  echo -e "  ${dim}⏭️   warp theme YAML  (yq not found)${reset}"
fi

# ─── Warp keybindings YAML ─────────────────────────────
if command -v yq &>/dev/null; then
  check "warp/keybindings.yaml" yq eval '.' "$DOTFILES/config/warp/keybindings.yaml"
else
  echo -e "  ${dim}⏭️   warp keybindings YAML  (yq not found)${reset}"
fi

# ─── Summary ────────────────────────────────────────────
echo ""
echo -e "  ${dim}─────────────────────────────────${reset}"
echo -e "  ${green}${pass_count} passed${reset}  ${red}${fail_count} failed${reset}"
echo ""

[ "$fail_count" -eq 0 ]
