# dotfiles — Tasks & Progress

## Phases

### Phase 1: Core Setup ✅
- [x] Install script (Homebrew, CLI tools, Ghostty, nvm, uv)
- [x] Shell config (zshrc, aliases, completions)
- [x] Git config (gitconfig, SSH key, gh auth)
- [x] Terminal config (Ghostty, Starship)

### Phase 2: AI Tooling ✅
- [x] Claude Code optional install
- [x] Global CLAUDE.md with environment prefs
- [x] Simplify AI config: symlink approach, remove Codex
- [x] Claude skills: project-new, project-resume
- [x] Project docs (ADR.md, PRD.md, TASKS.md)

### Phase 3: Polish ✅
- [x] README refresh after restructure
- [x] `sync.sh` — symlink doctor for drift detection/repair
- [x] Brewfile for declarative package management
- [x] Manage editor settings, global gitignore, zprofile
- [x] Clean up `.bak` artifacts from config reorg
- [x] ~~Test full clean install on fresh machine~~ (dropped: no fresh machine available, testing in-place instead)

### Phase 4: Prototyping Fast-Path ✅
- [x] Project templates: `data`, `web`, `api`, `cli`, `agent` archetypes
- [x] Updated `/project-new` — archetype selection + template copy
- [x] New skill `/graduate` — deploy to Fly.io or GCP Cloud Run
- [x] New skill `/learn` — end-of-session self-improvement loop
- [x] New skill `/explain` — educational mode with trade-off tables
- [x] `CLAUDE.md` — trade-off table convention + prototyping section
- [x] Brewfile — added `flyctl` and `google-cloud-sdk`
- [x] `install.sh` — creates `~/projects/` on fresh install

### Phase 5: Agent config sanity pass
Index format: `[T###]` ID, one-line goal, status, link to full task file in `tasks/`.

- [x] [T101] Prune `settings.local.json` + scope `settings.json` allow list to in-container — `done` → [tasks/T101.md](tasks/T101.md)
- [x] [T102] Remove Discord write pre-approval; keep Gmail draft — `done` → [tasks/T102.md](tasks/T102.md)
- [x] [T103] Slim `/ship` skill to minimum viable — `done` → [tasks/T103.md](tasks/T103.md)
- [x] [T104] Collapse `/project-resume` into inline SessionStart hook — `done` → [tasks/T104.md](tasks/T104.md)
- [x] [T105] Slim `/project-new`: drop Blocks, drop empty `.claude/` dirs, keep per-task files — `done` → [tasks/T105.md](tasks/T105.md)
- [x] [T106] Slim `/learn` skill (remove Monzo bits, drop memory step) — `done` → [tasks/T106.md](tasks/T106.md)
- [x] [T107] Audit skill usage from transcripts; delete unused — `done` → [tasks/T107.md](tasks/T107.md)
- [x] [T109] Templates: add `tests/` to `data` and `agent` archetypes — `done` → [tasks/T109.md](tasks/T109.md) *(work now moot — archetypes retired in T115)*
- [x] [T111] Tidy small bugs: project-new description, ADR hook MultiEdit, rm -rf deny — `done` → [tasks/T111.md](tasks/T111.md)
- [x] [T112] Slim global `CLAUDE.md` (target ≤80 lines) — `done` → [tasks/T112.md](tasks/T112.md)
- [x] [T113] Switch preferred notif channel to `terminal_bell` for Zed alerts — `done` → [tasks/T113.md](tasks/T113.md)
- [x] [T114] `/project-new`: seed `.claude/` (settings.json stub + README + hooks dir) — `done` → [tasks/T114.md](tasks/T114.md)
- [x] [T115] Retire `templates/` archetypes entirely; `/project-new` becomes docs-only scaffolder — `done` → [tasks/T115.md](tasks/T115.md)

### Phase 6: Windows machine port
- [x] [T116] Voyager Windows readiness: layout versioning, Kontroll, PC layer — `done` → [tasks/T116.md](tasks/T116.md)
- [x] [T117] Extract symlink map to OS-neutral `links.map` — `done` (Windows column + ps1 driver pending on the Windows machine) → [tasks/T117.md](tasks/T117.md)

### Phase 7: Claude Code ergonomics
- [x] [T118] `cca` — open the agent view in one go, per-project — `done` → [tasks/T118.md](tasks/T118.md)
- [x] [T119] Project-scoped permissions so dotfiles work stops prompting each session — `done` → [tasks/T119.md](tasks/T119.md)
- [x] [T120] Revive Raycast script command for cheatsheets, with an argument — `done` → [tasks/T120.md](tasks/T120.md)
- [x] [T121] Reformat cheatsheets for glanceability; unicode-safe renderer — `done` → [tasks/T121.md](tasks/T121.md)
- [x] [T122] Remove the AeroSpace resize binding mode; resize goes modeless — `done` → [tasks/T122.md](tasks/T122.md)
- [x] [T123] Close the border-colour audition on sage; tighten gaps — `done` → [tasks/T123.md](tasks/T123.md)
- [x] [T124] Make the focus highlight readable at a glance; unfocused windows lose their border — `done` → [tasks/T124.md](tasks/T124.md)
- [x] [T125] Test coverage for `aerospace.toml`; `⌥T` escape from an accidental float — `done` → [tasks/T125.md](tasks/T125.md)
- [x] [T126] Make the reconcile path remove, not just add — `sync.sh` prunes orphaned links + can't clobber a cloud vault; `install.sh` pre-trusts taps — `done` → [tasks/T126.md](tasks/T126.md)
- [x] [T127] Zed as system-wide default: file associations + `code` alias — `done` → [tasks/T127.md](tasks/T127.md)
- [x] [T128] Tests derive from the repo, not hard-coded counts; cheatsheet sync check; accordion off a single chord — `done` → [tasks/T128.md](tasks/T128.md)
- [x] [T129] Remove Obsidian config management; vaults keep settings locally — `done` → [tasks/T129.md](tasks/T129.md)
- [x] [T130] Untrack `~/.claude/settings.json` (per machine now); drop Codex — `done` → [tasks/T130.md](tasks/T130.md)
- [x] [T131] Offer the Claude config links on sync; remembered per machine (work laptop says never) — `done` → [tasks/T131.md](tasks/T131.md)
- [x] [T132] Track the Rex skill; ignore what tools write into `config/claude/`; bring the personal laptop through ADR-045/046 — `done` → [tasks/T132.md](tasks/T132.md)

## Changelog

### 2026-12-13
- ADR-049: AeroSpace and JankyBorders uninstalled (cask, formula, both taps) and removed from the repo: `config/aerospace/`, `links.map` row + `~/.aerospace.toml` link, Brewfile lines, Raycast `aerospace-shortcuts.sh`, `test.sh` AeroSpace block, settings permission, README/PRD sections. Custom `/ship` skill deleted (`config/claude/skills/ship/`); references dropped from `CLAUDE.md`, `/learn`, README, PRD. `show-shortcuts.sh` kept; its render tests now pick any existing sheet and skip with none.

### 2026-11-21
- T132 done (ADR-048): `config/claude/skills/rex/SKILL.md` tracked, so `/rex` follows the skills symlink to every machine that links Claude config. `.gitignore` gains `config/claude/skills/synced/` and `config/claude/tools/`, both written by other tools (`synced/` arrives through the `~/.claude/skills` symlink). `zprofile` puts `~/.local/bin` on `PATH` for login shells. Rex added to the README and PRD tool tables; no Brewfile line because no cask exists. The personal laptop was seven commits behind and still on the pre-ADR-045/046 layout, so the pull was preceded and followed by the migrations those ADRs describe: `~/.claude/settings.json` turned from a symlink into a real file first (keeping `model: fable` and the Rex `SessionStart` hook, dropping the `claude-for-financial-services` marketplace entry), then the five `Second Brain` vault settings links, which the pull left dangling, replaced with real files restored from `9bc01ae` and verified with `cmp`, and Obsidian's `obsidian.json` registry link replaced with an identical real file. Lesson: a pull that deletes a link source breaks every machine still linking it, and `sync.sh`'s prune only covers its fixed roots, so vault links needed doing by hand.

### 2026-11-11
- T131 done (ADR-047): new `claude` guard on the four Claude rows in `links.map`. `sync.sh` and `install.sh` ask once per run `Sync Claude config (...)? [Y/n/always/never]`; Enter links as before, `n` skips this run, `always`/`never` persist `dotfiles.skipClaude` in `~/.gitconfig.local`. `DOTFILES_SKIP_CLAUDE=1/0` overrides everything; with no TTY it links without asking. The TTY is probed before `links.sh`'s parse loop (stdin there is `links.map`) and prompting is opt-in via `LINKS_PROMPT=1`, so `make test` from a terminal never blocks. `test.sh` 37 → 39: precedence table and prompt answers, both against a scratch `$HOME`; mutation-tested (non-TTY default flipped, flag ignored, `never` storing false all fail). Prompt also driven on a real pty with `expect`, and `sync.sh` run end to end against a scratch `$HOME`: one prompt, `n` creates no Claude links, no-TTY links all four. README documents the prompt and the copy-then-`never` migration.

### 2026-09-29
- T130 done (ADR-046): `config/claude/settings.json` and its `links.map` row removed; each machine owns `~/.claude/settings.json` via `/config`. A `claude-setup.sh` wizard was built and tested (fresh/update/keep/restore-from-history all verified) but dropped before shipping as unlikely to be used; its `install.sh`/`sync.sh` wiring and tests went with it. Codex dropped in the same pass: optional install step, `config/codex/`, both `links.map` rows, the `codex` guard, and the `~/.codex` grants in `.claude/settings.json`; `~/.codex/model_catalog.json` localized first (identical copy). `test.sh` 38 → 37 (the `claude/settings.json` JSON check goes). Migration for machines with the old symlinks is in ADR-046. Resolves the `~/.claude/settings.json` drift noted under T129.

### 2026-09-28
- T129 done (ADR-045): Obsidian config is no longer managed. All 11 live symlinks (5 settings files × 2 Google Drive vaults, plus Obsidian's `obsidian.json` vault registry) were first replaced with byte-identical real files, verified with `cmp`, so nothing changed for either vault. Then removed: `config/obsidian/`, the `links.map` row, `links.sh` vault discovery and its `local` guard, `sync.sh`'s vault-to-vault themes/plugins sync (72 lines, the file now ends at the prune summary), `test.sh` Obsidian JSON checks, the `.gitignore` entry, the Obsidian permissions in `.claude/settings.json`, and the README/PRD Obsidian sections and keybinding column. Kept: `cask "obsidian"` in the Brewfile. The Monzo vault's `themes`/`plugins` symlinks to the personal vault were then undone as well: `.bak` originals restored in place, plus verified copies of the two items only the link had supplied (`themes/Catppuccin`, `plugins/obsidian-style-settings`); no symlinks remain in either vault's `.obsidian`. Validation sweep also found and removed `config/claude/skills/ship/ship`, a tracked self-referencing symlink to `/Users/francesco/...` committed by accident in `2bbccc1`. Found but deliberately not touched: `~/.claude/settings.json` is a real file rather than the managed symlink, rewritten 2026-09-28 10:18 with Monzo plugins, marketplace and an `aicodemetricsd` hook; `sync.sh` would relink it and shunt those to `.bak`, so reconciling is a user call.
- T127 done (ADR-043): `$EDITOR` was already Zed, but Cursor still held LaunchServices for py/ts/json/md/toml/yaml/go/rs and `/usr/local/bin/code` still pointed into Cursor.app. `ide.sh` now reclaims 36 extensions for Zed (including `.txt` from TextEdit; `.sh` stays with Ghostty) via `config/zed/set-default-app.swift`; verified with `NSWorkspace.urlForApplication(toOpen:)`. `zshrc` aliases `code` to `zed`. `test.sh` gains a `swiftc -parse` check.
- T128 done (ADR-044): `test.sh` 38 → 43. GitHub Actions had been red since at least 2026-08-15 on `links.sh builds LINKS from links.map`, which hard-coded "at least 15" unguarded rows; tmux's retirement (ADR-034) left 14, padded locally by the Zed rows and so invisible off CI. The check now walks `links.map` row by row: every unguarded macOS row must reach `LINKS` with its exact destination, every row's source must exist. Same treatment for every other hand-kept list: shell syntax covers `git ls-files '*.sh'` (6 → 11 scripts, parser picked by shebang), Zed and Obsidian JSON validation globs their directories. `links.sh`'s five-file Obsidian allowlist stays explicit on purpose: tests discover, linking into every vault is opt-in per file. New `aerospace CHEATSHEET.md matches aerospace.toml` check compares key sets per mode, replacing the "update this file when bindings change" honour system behind the Raycast cheatsheet. Mutation-tested on a scratch copy: a bogus map row and a sheet/toml mismatch both fail with named keys. `⌥,` (accordion) moved to service mode `,` after it was found silently stacking every window on persistent workspace 1; `⌥/` documented as the way back. Cursor.app and its root-owned `/usr/local/bin/code` removed by hand.

### 2026-08-17
- T126 done: `test.sh` 36 → 37 (ADR-042). The parity path was additive-only — `install.sh`/`sync.sh` add or relink, `brew bundle` only installs — so retiring a config stranded fossils on every already-provisioned machine. Prompted by a second-laptop `git pull`: ADR-034's tmux retirement had left `~/.config/tmux/tmux.conf` dangling with its dir behind, and the prune pass added to `sync.sh` turned up two more the same way (`~/.config/mc/ini`, `~/.config/ghostty/themes`). Prune rule: after the reconcile loop, remove any *broken* symlink pointing *into `$DOTFILES`* (scanning `$HOME` depth 1 and `~/.config`, `~/.warp`, `~/.codex`, `~/.claude` depth 4), then delete dirs left empty under `~/.config`. A broken link into the repo is provably ours (a live `links.map` row would have relinked it this run) and provably dead; a broken link elsewhere is left alone. Rejected `brew bundle cleanup` for symmetric package removal — it would uninstall the unmanaged-on-purpose tools of ADR-035 (`gcloud-cli`, hand-installed Keymapp); package retirement stays a by-hand step. Second fix, found because `sync.sh` clobbered the personal Obsidian vault twice mid-session: its vault-to-vault theme/plugin sync ran `mkdir -p "$_src"` then moved the target's real `themes`/`plugins` to `.bak` and symlinked them at the primary — but on a Google Drive vault the source is an online-only placeholder that `stat`s as a dir and lists entries while a symlink to it does not resolve, so both `[ -d ]` and `ls -A` prechecks pass and the target's Catppuccin theme + style-settings plugin get replaced by a dangling link. No cheap precheck beats cloud lazy-materialization, so it now attempts the link, verifies it resolves, and rolls the backup straight back when it doesn't. Third fix: newer Homebrew refuses formulae from untrusted third-party taps and `brew bundle` won't auto-trust, so a fresh `brew bundle` aborted on `felixkratz/formulae` → `borders`; `install.sh` now trusts every `tap` parsed from the Brewfile before bundling. `test.sh` gains a `no orphaned dotfiles symlinks` check — empty in CI and on a synced machine, so it never false-fails.

### 2026-08-16
- T125 done: `test.sh` 33 → 36 (ADR-041). Three AeroSpace checks, all against the tracked repo file rather than `~/.aerospace.toml`: TOML parses, every `mode <name>` command resolves to a declared mode, and the `borders` line in `after-startup-command` has two `0xAARRGGBB` colours plus a numeric width. Skipped with the existing `⏭️` convention when `python3` is missing, like the `ghostty` and `yq` guards. Nothing covered this file until T122 deleted a binding mode and left AeroSpace itself as the only validator, which is the wrong place to find out: `auto-reload-config = true` pushes a broken file to the live WM on save, and `reload-config --dry-run` reads the symlink, so it can only check a change after it is already live. Each check targets a *silent* failure — a dangling `mode` reference parses fine and shows up only as a dead keypress (the exact T122 risk), and malformed `borders` args are not a parse error at all, just a highlight that never appears, at the next AeroSpace launch. Rejected calling `reload-config --dry-run` from `test.sh`: it would pin the suite to a macOS box with AeroSpace running, break CI, and still only validate the symlink. Also added `alt-t = 'layout tiling'`, a one-way escape from the accidental float that started this whole sequence — `alt-shift-f` is one Shift from `alt-f`, a floating window ignores focus and move commands, and that reads as AeroSpace being broken rather than one window having changed state. Idempotent, verified: repeat runs exit 0 with "Already in the requested tiling mode". Rejected moving `alt-shift-f` away from `alt-f`, which would cost muscle memory to fix what a recovery key fixes for free. Cheatsheet gains `⌥T`. Third fix, found while checking that the `⌥T` row actually rendered (it did not): `show-shortcuts.sh` hard-coded `DOTFILES="${HOME}/dotfiles"`, so it always read the live checkout's sheets regardless of where it ran. Invisible under Raycast, which invokes the live copy anyway, but it meant `test.sh`'s two cheatsheet checks were validating `~/dotfiles` instead of the tree under test, so a worktree or fresh clone could pass tests describing a file it does not contain. Now resolved from `${BASH_SOURCE[0]}` three levels up, with the old path as fallback. Corrects the note in the T122 entry above: `log` is a zsh **builtin**, not a zshrc function, nothing in this repo shadows it.
- T124 done: sage rejected in use, twice, as still not obvious at a glance. Final values `active_color=0xff00e676` (vivid green), `inactive_color=0x00000000` (fully transparent), `width=8.0`; gaps stay at 6 (ADR-040 amended). Three errors in T123, worth keeping: (1) it selected on the wrong metric — contrast was the correct rebuttal to "hard to tell apart" but the wrong thing to then optimise, and scoring contrast × HLS saturation ranks sage last of everything measured (7.20:1 × 20% = 1.4, vs 11.1 Mocha yellow, 9.8 the green chosen), because a desaturated colour reads as one more shade of grey however well it separates on luminance; (2) the `width` 8.0 → 4.0 cut shipped in the same commit and worked directly against the highlight, trading legibility for the gaps complaint; (3) the strongest lever went unused for two rounds — alpha `00` on the inactive colour means unfocused windows draw no border at all, so exactly one border exists on screen and focus requires no comparison. That also cuts total border clutter versus any opaque inactive, which is why width could return to 8.0 without reopening the separation complaint. Candidates were scored before picking rather than chosen by eye, and previewed live on the running `borders` process before commit.
- T123 done: border-colour audition open since ADR-033 is closed (ADR-040). `after-startup-command` now runs `borders active_color=0xffa3b18a inactive_color=0xff11111b width=4.0` — sage on Mocha crust — and all six gap values drop 8 → 6. Reported as the borders being "hard to tell apart", but measurement said contrast was never the problem: the live pair `0xffe1e3e4` on `0xff494d64` was already 6.45:1. Both were neutral greys, so focus was signalled by luminance alone against a screen full of grey window chrome. Hue is the fix, which is why the new active is *less* luminous and reads as more obvious: sage is 7.20:1 against the `#1e1e2e` base while being a colour nothing else uses. Inactive drops to crust at 1.14:1, effectively invisible, so unfocused windows stop competing. Border width 8.0 → 4.0 because a fat border reads as separation exactly like a gap does, so it fed the second complaint. Passed over: Mocha green `#a6e3a1` (11.03:1, mint not sage, bright enough to pull the eye off content), mauve, blue, teal, peach. Sage is deliberately not a Catppuccin swatch — no Mocha entry is a muted grey-green, and being unlike everything else on screen mattered more than palette purity here. First time since ADR-033 that the tracked values and the running process agree; the Macchiato drift ADR-039 preserved is resolved rather than tolerated. Previewed live before committing, since `after-startup-command` only fires at AeroSpace start and `reload-config` does not repaint borders.
- T122 done: `alt-r = 'mode resize'` and `[mode.resize.binding]` removed from `config/aerospace/aerospace.toml` (ADR-039). The mode captured the whole keyboard with `on-mode-changed = []`, so entering it gave no feedback and every key outside `h/j/k/l/b/↩/esc` was silently swallowed — indistinguishable from a hung keyboard, which is exactly how it presented. Resizing was already available modelessly via `alt-i`/`alt-o` (+ `alt-minus`/`alt-equal` aliases), and the mode's only unique binding, `b = balance-sizes`, is promoted to `alt-b`. Cost, recorded in the ADR: no explicit width-vs-height override, `resize smart` follows the container orientation and `⌥/` flips it. Cheatsheet loses the Resize mode section, gains a `⌥B` row. The first fix attempted was a JankyBorders colour swap driven by `on-mode-changed`; rejected after finding `borders` is a single re-invoked process whose colour is still the open audition from ADR-033 — the live instance (PID 40195, started 12:54 on 15 Aug, ~4 h after AeroSpace, so not from `after-startup-command`) runs Macchiato `0xffe1e3e4`/`0xff494d64` at `width=6.0` while the toml declares Mocha `0xffa6adc8`/`0xff313244` at `8.0`, and any restore command would have hard-coded one and silently ended the audition. Left as-is on purpose. `test.sh` 33/33; toml separately parsed with `tomllib` and `aerospace reload-config --dry-run --warnings-as-errors` run against the live symlink after landing, since no test covers toml syntax.
- Diagnosed alongside, no code change: the ~20 simultaneous Ghostty permission dialogs were 22 `kTCCServiceSystemPolicyAppData` prompts triggered by `brew bundle check --verbose` and `brew outdated --cask --greedy` walking all 12 casks' app-support folders; TCC attributes them to Ghostty as the responsible app while the accessor is `com.anthropic.claude-code`. Note `log` resolves to a zsh **builtin** (`whence -v log`), not to anything in this repo, so forensics needs `/usr/bin/log show --predicate 'process == "tccd"'` — corrected in T125, the original entry blamed a zshrc function and there is none. Two AeroSpace windows would not tile side by side because one Brave window was `layout=floating` (a slipped Shift on `⌥⇧F`, one key from `⌥F` fullscreen) and workspace 5's root was `v_tiles`; fixed live with `aerospace layout horizontal --workspace 5 --root`. Also found: `keymapp` is declared at `Brewfile:47` but installed by hand and unknown to Homebrew, so `brew bundle check` fails until it is adopted — left for an explicit call since adopting means an install.
- Note for background sessions: this repo's `.claude/settings.json` sets `worktree.bgIsolation: "none"` (T119), but that only loads when the session's project scope **is** `~/dotfiles`. A background job launched from `~` gets the isolation guard anyway and must use a worktree, then fast-forward `main` onto it, because the worktree copy is not what `~/.aerospace.toml` symlinks to.

### 2026-08-15
- T121 done: `config/aerospace/CHEATSHEET.md` rewritten for glanceability — macOS modifier symbols (`⌥⇧ H/J/K/L`) with a legend line instead of spelled-out `alt shift h/j/k/l`, key column padded in the source so the raw markdown reads as a table, sections reordered, em-dash headings turned into parentheticals. That change exposed a real renderer bug: macOS ships awk 20200816, which measures `length()` in **bytes**, and each modifier glyph is 3 bytes, so `%-10s` padding on `⌥⇧F` came out 6 spaces short and collapsed the column. The generic workaround does not exist in this awk (`gsub(/[\200-\277]/, ...)` matches nothing, so continuation bytes cannot be counted), hence `dwidth()`, which normalises a known glyph vocabulary to one byte before measuring. Also: column width now computed per table rather than per file, so the Workspaces section no longer inherits the widest key on the sheet, and `**bold**` converts to ANSI instead of leaking asterisks. `test.sh` 33/33 (+1 alignment check, markdown-leak check extended to `**`); the alignment check was verified to actually fail by inserting an unknown glyph before restoring the file. `aerospace.toml` keeps its `alt-shift-h` spelling, that is AeroSpace's config syntax rather than a display choice. ADR-038 amended.
- Machine drift cleanup, prompted by diagnosing rough Cmd+Tab app switching: Glaze 0.8.0 (never launched, 648 MB support dir, plus an `app.glaze.macos.main.cross-app-broker` LaunchAgent that registered global hotkeys) and the old stable Raycast 1.104.22 (last used 2026-07-25, 404 MB) both uninstalled to Trash, along with the now-dangling `Raycast` login item. Raycast Beta kept as the sole launcher and window switcher. About 1 GB reclaimed, all recoverable until Trash is emptied. Two things left on purpose: `~/Library/Keychains/glaze-local-signing.keychain-db` (keychain files not deleted without an explicit ask) and `~/Library/Containers/com.raycast.macos.RaycastAppIntents` (SIP-protected, needs Full Disk Access). Neither app was ever in the Brewfile, so nothing tracked changed. Root cause of the switching problem is upstream of all of it and still open: the Voyager right-thumb key is a mod-tap (tap `Tab` / hold `Left Shift`) on the default ~200 ms tapping term, so holding Tab a fraction long sends Shift and the switcher reverses or stalls. That fix is firmware-side in Oryx (`JmV6W`), since `pull-layout.sh` is a read-only `query getLayout` and `kontroll` only drives layers and LEDs, so there is no path from this repo to the board. Also established: macOS exposes no toggle for the Cmd+Tab switcher (no `symbolichotkeys` entry binds keycode 48), and Raycast's hotkey recorder cannot capture Cmd+Tab because the system claims it first, so the route is to bind Raycast's Switch Windows to a chord macOS does not reserve and have the Voyager send that chord.
- T120 done: `config/raycast/scripts/` restored (ADR-038, partially reversing ADR-019). `show-shortcuts.sh` takes one optional argument resolved as exact sheet name → unique prefix → search across all sheets, and still falls back to the frontmost app with no argument; `aerospace-shortcuts.sh` is a titled wrapper so Raycast root search matches "aerospace", which the generic title never could. Sheets are discovered from `config/*/CHEATSHEET.md` and `config/raycast/shortcuts/*.md`, so `config/aerospace/CHEATSHEET.md` is read in place with no copy to drift. The script does its own markdown rendering (tables flattened to aligned columns, ANSI bold headings) because `fullOutput` is a plain-text view that renders ANSI but not markdown. Raycast deliberately **not** back in the Brewfile: ADR-019's failure was the cask timing out on Cloudflare R2 during `brew bundle`, and the scripts were collateral, so it keeps `gcloud-cli`'s installed-but-unmanaged status. Raycast's built-in Search Menu Items was checked and cannot cover this: it reads the frontmost app's menu bar over the accessibility API, and AeroSpace is never frontmost. One manual step remains, unautomatable: register `~/dotfiles/config/raycast/scripts` under Raycast, Extensions, Script Commands. Third command `cca.sh`: type "CCA" in Raycast to get the agent view in a new Ghostty window, calling the T118 zsh function through `open -na Ghostty --args -e /bin/zsh -ic` (Ghostty has no CLI launch on macOS; the shell must be interactive for zshrc to define `cca`). Opens at `$HOME` rather than `/` — the view lists all agents whatever its cwd, so `/` would only strip `CLAUDE.md`, the repo and permission scope from anything dispatched out of it; `DEFAULT_DIR` is one line to change. Verified inside a real Ghostty window: function resolves, cwd correct, `claude` on PATH. `test.sh` 32/32 (+10: per-script syntax, executable bit, required metadata, and a check that no markdown pipes or backticks leak into the rendered output).
- T119 done: new project-scoped `.claude/settings.json` in the repo root pre-approves edits to everything `links.map` points at (all 20 macOS destinations) plus the generated per-machine files (`~/.editor_env`, `~/.gitconfig.local`, `~/.zshrc.local`), so a dotfiles session stops re-asking every morning. The repo had `Read` rules but no `Edit`/`Write` rule anywhere, which is why reads were silent and every write prompted. Deliberately project scope, not the symlinked user-scope `config/claude/settings.json`: `Edit(~/.zshrc)` granted globally would let any session in any project rewrite the shell rc, contradicting `CLAUDE.md`. `~/.claude` is enumerated file by file rather than wildcarded so the grant cannot reach `history.jsonl`, `sessions/` or `projects/`; `~/.warp/**` and `~/.codex/**` stay wildcards since those trees are wholly managed. Same file sets `worktree.bgIsolation: "none"`, because a background session editing a worktree copy of this repo changes nothing (not symlinked into `$HOME`) and worktrees branch from `origin/main`, missing this checkout's uncommitted work. `settings.local.json` (drifted back to ~80 entries since T101's prune) left for a separate pass. Note the macOS "access data from other apps" dialog is TCC, not Claude Code: it covers `~/Library/Application Support/obsidian/` and is granted per terminal in System Settings, Privacy & Security, unreachable from any repo file. Also fixed `config/voyager/README.md`, which still pointed at Oryx layout `ZlBeJ` after ADR-036 repointed the board to `JmV6W`. ADR-037 prepended.
- T118 done: `cca` added to `zshrc` — opens the Claude Code agent view (`claude agents`, already a built-in subcommand) with `--permission-mode auto` to match `cc`. Takes an optional path or zoxide query (`cca stdate` → `~/projects/save-the-date`), runs in a subshell so `$PWD` survives, and fails loudly on an unresolvable query. Convention recorded: launch the view from the project root, never from `~` — the view and every session it dispatches inherit that cwd, which is what resolves `CLAUDE.md`, `.claude/settings.json`, hooks and skills at session start; naming the project in the prompt afterwards loads none of it. `--cwd` filtering left off by default on purpose (cross-project overview is the point). No ADR: same weight as the `kb` helper below, the reasoning lives in tasks/T118.md.
- Keymapp auto-connect diagnosed: the setting was already on (`startup_autoconnect=1`); it only fires at Keymapp launch, and Keymapp had been running since Aug 6, so today's hotplug never triggered it. Keymapp added as a hidden login item, and a `kb` function added to `zshrc` for mid-session hotplug (idempotent, prints status). Voyager README updated. Post-`brew upgrade` health verified: single Ollama (0.32.3), Kontroll connected, AeroSpace + borders running.
- Claude Code model unpinned + Voyager snapshot fixed (ADR-036): `"model"` removed from tracked `config/claude/settings.json` (it churned on every `/model`), default moved to `~/.zshrc.local` as `ANTHROPIC_MODEL="opus[1m]"` (env var beats settings files; `/model` + `s` for session-only). `pull-layout.sh` was pinned to layout `ZlBeJ` but the board runs `JmV6W/nlyLVb` — repointed and re-snapshotted, layers unchanged (PC still layer 7). `cmux` uninstalled.
- Brew drift resolved (ADR-035): Ollama de-duplicated (formula + broken launchd service removed, cask kept, CLI now 0.32.3, `gemma4` model intact); `docker-compose` added to Brewfile; `duti`, `poppler`, `micro`, `comfy-cli` uninstalled; `gcloud-cli` left installed but unmanaged on purpose (per-project tool). Keymapp cask verified as ZSA's own CDN artifact so fresh machines are fine; `--adopt` for this machine's manual install needs sudo, noted in the Voyager README as a by-hand step. Kontroll/Keymapp API confirmed still working end-to-end. Five stale `*.bak` files (Feb–Aug, all pre-adoption originals) deleted from `~` and `~/.config`.
- Repo tidy-up + machine drift audit (ADR-034): tmux fully removed (Brewfile, `config/tmux/`, links.map row, dangling `~/.config/tmux` symlink); `local` link guard added to `links.sh` so gitignored sources (Obsidian vault registry) skip instead of producing dead symlinks on a fresh clone; README corrected (install step 3 listed flyctl/gcloud-cli which aren't in the Brewfile, AeroSpace/JankyBorders missing from the tool table and file tree, guard docs). Audit found unmanaged brew installs (docker-compose, duti, flyctl, micro, poppler, ollama formula, cmux, gcloud-cli) and an ollama formula/cask duplicate — left undecided pending user call. 22 tests green, `sync.sh` 30/30 links OK.
- Resize bindings `alt-i`/`alt-o` (in/out) added for the Voyager's awkward `-`/`=` placement; minus/equal kept as aliases.
- AeroSpace + JankyBorders brought under dotfiles management (ADR-033): Brewfile gains `nikitabobko/tap`, `felixkratz/formulae`, `cask "aerospace"` (codifies pre-existing unmanaged install), `brew "borders"`; config at `config/aerospace/aerospace.toml` → `~/.aerospace.toml` via links.map; borders launched from AeroSpace after-startup-command. Config customized (resize mode, float toggle, gaps, trimmed workspaces, Ghostty launcher, Catppuccin border colors — final color still being auditioned). README gains dated "Pending decisions" section (floating rules, app-to-workspace pinning). Cheatsheet at `config/aerospace/CHEATSHEET.md`. ADR-033 prepended; PRD synced.

### 2026-08-08
- T116 done: PC layer (renamed from WIN — it serves Linux too) built in Oryx as layer 7 and flashed (revision `XbQP69`): thumb Cmd → LCtrl, W/Z/X/C/V holds → Ctrl+letter, Esc hold = LGUI, all else transparent; Media gains double-tap TO(7)/TO(0) fallback toggles. Snapshot re-pulled into `layout.json`. Verified end-to-end with Kontroll: `connect -i 3`, `set-layer -i 7` / `-i 0` round-trip against firmware `ZlBeJ/XbQP69`. Voyager README updated (PC-layer section, auto-connect note in one-time setup). Remaining Windows work (login task in `windows/install.ps1`) tracked under T117's pending Windows column.
- T116 unblocked: Keymapp API now works on macOS. Root cause confirmed as the sandboxed build's 105-char socket path; ZSA support (email) advised installing directly from zsa.io/flash — that build is unsandboxed, socket binds at `~/Library/Application Support/.keymapp/keymapp.sock`. Verified with `kontroll status` (Keymapp 1.3.7). Voyager README known-issue section rewritten as resolved; brew cask entry kept (fetches the same official artifact), `--adopt` noted for re-adoption. Remaining: WIN layer 7 in Oryx + snapshot re-pull.

### 2026-07-31
- T117 done: symlink definitions extracted from `links.sh` bash arrays into `links.map` (pipe-delimited: source | label | guard | mac dest | win dest); `links.sh` is now the macOS driver parsing the map into the unchanged `LINKS` array — output verified byte-identical, `install.sh`/`sync.sh` untouched. Rejected a bash→PowerShell converter (semantic, not syntactic differences — ADR-032); `windows/install.ps1` will be thin and hand-written, reading the same map. `test.sh` +2 checks (22 total).
- T116 started: added `config/voyager/` (`pull-layout.sh` Oryx GraphQL snapshot + first `layout.json` commit + README with WIN layer spec), `cask "keymapp"` in Brewfile, Kontroll install step in `install.sh`. Auto-mode classifier blocked agent-side installs (correctly, per host safety); Keymapp install + Kontroll binary placement left as user-run steps. WIN layer: 7 key changes (Cmd thumb → Ctrl, W/Z/X/C/V holds → Ctrl, Esc hold = Win); Hyper + home-row mods port untouched. `install.sh` also prints a post-install notice when keymapp.app is present: enable the Keymapp API + launch at login, verify with `kontroll status`. `test.sh` 20/20 green. ADR-031 prepended.

### 2026-07-29
- `/doctor` audit (50 sessions, 15 projects, 2026-07-14 → 2026-07-29): retired `/project-new` (last used 2026-03-24) and `/project-resume` (last used 2026-05-23, already disabled via `skillOverrides`); `/ship` and `/learn` remain. Dropped the `/project-resume` pointer from `session-start.sh`, the `/project-new` reference and redundant slash-command bullets from `CLAUDE.md`, and the stale `skillOverrides` entry from `settings.json`. Uninstalled 4 zero-use plugins (`skill-creator`, `frontend-design`, `notion`, `discord`); `linear` kept (331 uses). Synced `PRD.md` and `README.md`. ADR-030 prepended. Install, hooks, and version all healthy; `permissions.defaultMode` already `auto`.

### 2026-05-23 (session 25)
- T115 done: deleted all five `templates/` archetypes (`data`, `web`, `api`, `cli`, `agent`); `/project-new` rewritten as docs-only scaffolder (drops archetype menu, template copy, uv-lock step; always writes default `.gitignore`); container infra now built agentically per-project based on real requirements rather than archetype guesswork. Dropped `flyctl` and `gcloud-cli` from Brewfile (added for `/graduate`, already retired in T107). Updated `CLAUDE.md`, `PRD.md`, `README.md`, `config/claude/skills/learn/SKILL.md` to drop templates references. T108 (per-project MCP) and T110 (transcript cull) dropped: task files deleted, lines removed from index. ADR-029 prepended.
- T114 done: `/project-new` Phase 3 now seeds `.claude/settings.json` (empty stub), `.claude/README.md` (convention doc), `.claude/hooks/.gitkeep` (placeholder dir). Phase 4 summary updated. User confirmed scope: hooks meant Claude Code hooks (not git hooks); settings.json kept as minimal valid stub.
- T107 done: audited `~/.claude/projects/**/*.jsonl` for slash-command invocations (both `<command-name>` user-typed and `Skill` tool model-triggered). Results: `/ship` 25/30d, `/project-resume` 21/30d, `/learn` 2/30d, `/project-new` 0/30d (kept — scaffold tool, slow cadence), `/explain` 0 all-time, `/graduate` 0 all-time, `/slides` 0 all-time. Retired `/explain`, `/graduate`, `/slides`. Cleaned references in `CLAUDE.md`, `PRD.md`, `README.md`, `config/claude/skills/project-new/SKILL.md`, `templates/api/deploy/fly/fly.toml`. Unblocks T108.
- T109 done: added `tests/__init__.py` + `tests/test_smoke.py` to `templates/data/` and `templates/agent/`. Both archetypes' Makefile `test` targets already run `pytest` with auto-discovery, so the smoke test is picked up cleanly.
- Gitignore: added `**/.claude/session-current.md` to `config/git/ignore` (was previously missed — session-current is the project-resume handoff convention and should be local-only).

### 2026-05-22 (session 24)
- T113 done: flipped `preferredNotifChannel` in `config/claude/settings.json` from `ghostty` to `terminal_bell` so agent notifications surface through Zed's integrated terminal.
- T105 done: tightened `/project-new` description; dropped empty `.claude/{agents,skills,rules}` from scaffold `mkdir` and Phase 4 summary; replaced daily-`/project-resume` line in template with SessionStart-is-default phrasing; dropped `**Blocks:** —` from per-task template.
- T106 done: rewrote `/learn` to 52 lines (from 86). Removed Monzo Comms check block, dropped Step 5 (Save memories — auto-memory handles it), tightened Step 2 analysis prompts.
- T112 done: slimmed global `CLAUDE.md` from 146 to 84 lines. Cut CLI tools table, Shell aliases, Monzo directory shortcuts, inline Dockerfile uv snippet. Medium-trim Tone and Project Docs sections; folded Git/GitHub into Environment. Added **Tool Discovery** section instructing the agent to Read `~/.zshrc` and `~/.zprofile` before grepping or assuming an install is needed — addresses the recurring "naive grep" failure mode.

### 2026-05-21 (session 23)
- T103 done: rewrote `config/claude/skills/ship/SKILL.md` to 18 body lines; removed duplicate `Step 3` header; dropped the "Check scope" preamble; kept spartan one-line rules and confirmation gate.
- T104 done: added `config/claude/hooks/session-start.sh` and symlinked `config/claude/hooks → ~/.claude/hooks` via `links.sh`. Hook prints `<proj>: <branch>, <sync_state>, <dirty>` + last 3 commits + first 3 pending `[T###]` tasks. Replaces the old "go run /project-resume" SessionStart message; `/project-resume` skill kept as the explicit full-briefing path with updated description.
- T112 opened: slim global `CLAUDE.md` to ≤80 lines (currently ~145).

### 2026-02-16 (session 1)
- Replaced `ai/` concatenation approach with symlinked `CLAUDE.md` at repo root
- Removed Codex CLI support (install, config, shell completions)
- Added `PROJECT.md` and `DESIGN.md` for managed project documentation
- Updated `CLAUDE.md` with session-start detection for managed projects

### 2026-02-16 (session 2)
- Verified `project-new` and `project-resume` skills, symlinked `~/.claude/skills` and `settings.json` to dotfiles repo
- README refresh: added `claude/` directory to file structure, documented skills and settings symlinks, fixed bat link typo

### 2026-02-16 (session 3)
- Added `sync.sh` — lightweight symlink doctor that detects/repairs broken links
- Extracted shared link map into `links.sh`, sourced by both `install.sh` and `sync.sh`
- Merged Ghostty config drift: theme → Selenized Light, window-decoration → auto
- Relinked `~/.config/ghostty/config` back to repo via `sync.sh`

### 2026-02-16 (session 4)
- Added sync.sh and links.sh documentation to README
- Fixed project-resume skill: simplified git commands, prevent parallel tool call errors
- Added CLAUDE.md guidance: update project docs before committing, not after

### 2026-02-16 (session 5)
- Made directory navigation aliases conditional: only create if directory exists (works across personal/work machines)
- Made Claude Code statusline portable: moved statusline.sh to repo, use $HOME instead of hardcoded username
- Added statusline.sh to links.sh for automatic symlinking
- Documented directory navigation aliases in CLAUDE.md
- Updated README with statusline.sh in file structure and symlink table

### 2026-02-17 (session 6)
- Moved claude/ to config/claude/ for visual consistency in repo
- Updated links.sh, README file structure and symlink table
- Enhanced statusline to match Starship prompt
- Added ADR-007 documenting config directory organization principle

### 2026-03-10 (session 7)
- Added `Brewfile` — declarative package manifest
- Added `config/cursor/` — Cursor editor settings.json and keybindings.json
- Added `config/git/ignore` — global gitignore
- Added `zprofile` — managed .zprofile with brew shellenv
- Updated `install.sh` to use `brew bundle install`
- Cleaned up `.bak` artifacts
- Added ADR-008, ADR-009

### 2026-03-13 (session 8)
- Added Warp terminal as a second managed terminal alongside Ghostty
- Created themes for Ghostty and Warp
- Added `config/warp/` with theme YAML and keybindings
- Added ADR-010, ADR-011

### 2026-03-13 (session 9)
- Added cmux terminal preferences (later removed in session 12)
- Switched Ghostty theme to catppuccin-mocha, opacity 85% → 80%
- Added Ghostty tab navigation keybindings
- Added ADR-012

### 2026-03-14 (session 10)
- Added `templates/` with 5 archetypes
- Created skills: `/graduate`, `/learn`, `/explain`
- Added trade-off table convention to CLAUDE.md
- Added `flyctl` and `google-cloud-sdk` to Brewfile
- Added ADR-013

### 2026-03-27 (session 11)
- Explored terminal email via himalaya — reverted, too convoluted
- No net changes to dotfiles

### 2026-04-09 (session 12)
- Simplified to Cursor-primary workflow: removed cmux, Midnight Commander, micro
- Unified on Catppuccin Mocha theme across all tools
- Migrated Python templates from pip to uv
- Added ADR-014, ADR-015

### 2026-04-14–16 (session 13)
- Added Zed editor config (`config/zed/`)
- Created `ide.sh` — standalone IDE installer with multi-select and default picker
- Switched primary editor from Cursor to Zed
- Made editor symlinks conditional (only if app installed)
- Moved git `[user]` to `~/.gitconfig.local` for machine-agnosticity
- Aligned keybindings across all tools (unified table in README)
- Architecture review: fixed step numbering, dead code, stale references, test.sh issues
- Migrated doc convention: DESIGN.md → ADR.md (reverse-chronological), PROJECT.md → TASKS.md, created PRD.md
- Added fd to Brewfile, removed dead bun config, empty ghostty/themes, property-management template
- Meta-analysis: updated CLAUDE.md with lessons learned
- Added ADR-016, ADR-017

### Phase 5: Notes & Launcher Integration ✅
- [x] Obsidian shared config (appearance, app, plugins, hotkeys)
- [x] Dynamic vault discovery in links.sh via jq
- [x] Documentation updates (README, ADR, PRD, TASKS)
- [ ] Test Google Drive symlink persistence over time

## Changelog

### 2026-05-21 (session 22)
- Opened Phase 5: Agent config sanity pass (T101–T111) tracked via new per-task file convention in `tasks/`
- T101 done: pruned `settings.local.json` from 73 lines to 22 lines; scoped `settings.json` allow list to in-container patterns (`make`, `docker compose`); removed host-runtime allows (`python`, `npm`, `npx`)
- T102 done: removed Discord write pre-approval (`discord__reply`, `discord__fetch_messages`); kept Gmail draft pre-approval
- T111 done: cleaned `/project-new` description (no longer contradicts `disable-model-invocation: true`); PostToolUse hook matches MultiEdit too; replaced `Bash(rm -rf *)` deny theatre with broader patterns including `Bash(sudo:*)`
- Added ADR-026 (Phase 5 + per-task file convention for dotfiles)

### 2026-05-21 (session 21)
- Added three non-negotiable sections to `CLAUDE.md`: **Host Safety** (universal host-install ban), **Coding Projects, Containerised by Default**, and **Agentic Safety** (secrets/sudo/working-dir/git-safety/prompt-injection/cloud-MCP-writes)
- Generalises ADR-015 from Python-only to all runtimes; codifies implicit safety assumptions so the agent doesn't re-derive them per session
- Updated PRD.md (new "Agent Operating Rules" section), added ADR-025

### 2026-05-17 (session 20)
- Removed Forge Code: deleted `config/forge/forge.toml`, `links.sh` symlink, `install.sh` step, and `>>> forge initialize >>>` block from `zshrc`
- Set `ZSH_THEME="robbyrussell"` to replace the Forge-owned prompt
- Removed forge binary (`~/.local/bin/forge`) and runtime dir (`~/.forge/`)
- Updated CLAUDE.md, PRD.md, README.md, ADR.md (ADR-024)

### 2026-05-18 (session 19)
- Overhauled Zed keymap: unified `cmd-opt` scheme replacing mixed `alt-shift`/`ctrl-shift`/`ctrl-alt` prefixes
- Panel toggles: cmd-opt-t/p/g/a/r; splits: cmd-opt-v/h; pane focus: cmd-opt-arrow; tabs: cmd-opt-space/tab; zoom: cmd-opt-m
- Added `"close_panel_on_toggle": true` to settings for consistent show/hide behaviour across panels
- Used Zed `unbind` syntax for targeted conflict removal (agent::NewThread, pane::CloseOtherItems, etc.)
- Added `AgentPanel` context: cmd-n → new thread, cmd-opt-t → close panel from within
- Updated Zed appearance: system-adaptive Catppuccin (Frappé/Latte), ZedMono fonts, minimap on hover, git panel bottom dock
- Updated PRD.md keybinding table, added ADR-023

### 2026-05-03 (session 18)
- Fixed OMZ plugin symlinks: individual `.zsh` files with `.plugin.zsh` suffix instead of symlinking Homebrew `share/` dirs
- Fixed Codex config: top-level `model`/`model_provider` keys, removed dead `[model_providers.ollama-launch]` block
- Simplified Forge config to `[session]` only; added `forge provider login ollama` step to `install.sh`
- Changed Zed terminal font to `JetBrainsMono Nerd Font Mono` for icon support
- Verified Codex and Forge both route to local Ollama with `gemma4`
- Added ADR-022

### 2026-05-02 (session 17)
- Replaced Starship with Oh My Zsh as shell framework
- Rewrote `zshrc`: OMZ block with `plugins=(git brew zsh-autosuggestions zsh-syntax-highlighting)`, `ZSH_THEME=""` so Forge owns prompt, history after source, `add-zsh-hook` for bell, Forge block last
- Added OMZ install step to `install.sh` with `KEEP_ZSHRC=yes RUNZSH=no CHSH=no` + Homebrew plugin symlinks
- Removed `brew "starship"` from Brewfile, starship symlink from `links.sh`, starship test from `test.sh`
- Deleted `config/starship.toml`
- Updated README, PRD, ADR (ADR-021), TASKS

### 2026-05-02 (session 16)
- Added Codex CLI as optional install (`brew install --cask codex`)
- Created `config/codex/config.toml` with Ollama provider and `gemma4` default model
- Symlink in `links.sh` conditional on `codex` being in PATH
- Updated README, PRD, ADR (ADR-020), TASKS

### 2026-05-02 (session 15)
- Removed Raycast from Brewfile and `config/raycast/` — cask times out on Cloudflare R2 during install
- Removed Cursor and VS Code from `ide.sh` and `links.sh` — Zed-only setup
- Deleted `config/cursor/` from repo
- Added Tolaria cask to Brewfile
- Renamed deprecated casks: `docker` → `docker-desktop`, `google-cloud-sdk` → `gcloud-cli`
- Brew bundle now streams filtered output live (`--line-buffered` grep, `-u` sed)
- Added ADR-019

### 2026-05-02 (session 14)
- Unified Obsidian config across vaults: Minimal theme, starter hotkeys, community plugins
- Created `config/obsidian/shared/` with 5 shared config files symlinked into each vault
- Dynamic vault discovery in `links.sh` via `jq` parsing of `obsidian.json`
- Added Raycast to Brewfile and `install.sh` macOS defaults
- Created Raycast Script Command (`show-shortcuts.sh`) for per-app shortcut display
- Created per-app shortcut reference files in `config/raycast/shortcuts/`
- Updated README with Obsidian column in keybindings table, Obsidian config section, Raycast section
- Added ADR-018

## Open Questions
None.
