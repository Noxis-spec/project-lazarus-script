# Changelog

All notable changes to this project are documented in this file.

The format is based on Keep a Changelog, and this project adheres to Semantic Versioning.

## [3.0.0] — 2026-12-08

### Added
- **Anti-Cheat Bypass**: Implemented a background hook to block game anti-cheat checks (`SendData`, `MemCheck`, `AC Tamper`, `ZombieBox`, `ESP`). This makes the hub much safer to use.
- **Weapons Tab (Placeholder)**: Added a new tab dedicated to weapon modifications with a placeholder message.
- **External Link Button**: Added a button in the Weapons tab that copies the open-source weapon mod script link to the clipboard for players who want advanced weapon mods right now.
- **Kill Aura (Triggerbot)**: Fully implemented a stable Triggerbot with Raycast (Wall Check) to only shoot zombies that are in line of sight.
- **Keybinds (PC)**: Added Keybinds for Noclip, Speed, and Triggerbot.
- **Perk ESP**: Added colored ESP with text labels for all 5 perk machines (Juggernog, Speed Cola, etc.). Mule Kick is dark green, Double Tap is yellow.
- **Double Points**: Added a working point multiplier/spammer via `ClientDiff`.

### Changed
- **Massive Code Cleanup**: Removed all broken experimental features (`getgc`, Weapon Mods, GC Scan) that were causing the UI to crash or fail to load.
- **Main UI**: Reorganized the menu into stable, working tabs (Main, Weapons, Perks, Teleports, Visual, ESP, Misc, Credits, About).
- **Teleports**: Re-coded Teleports to use strict coordinates (School map) to prevent under-map falling.
- **Version Bump**: Updated project version to 3.0.0.

### Removed
- **Rapid Fire / Weapon Mods (Internal)**: Removed the internal weapon modification code (Rapid Fire, No Spread, Instant Reload) due to severe incompatibility with the UI and anti-cheat.
- **Kill All Zombies**: Removed the experimental "Kill All" feature as it was unstable and caused crashes.
- **Smart Teleports (Lab)**: Temporarily removed the "Smart Teleport" for the Lab map due to searching issues (it was teleporting to School coordinates). To be fixed in a future update.
- **Fake Nuclear Bomb**: Removed the fake Nuke script as it had no effect.

## [2.5.2] — 2026-12-08

### Added
- **Dark Green Mule Kick**: Changed the ESP color and text for Mule Kick to dark green.
- **Bypass**: Added the initial anti-cheat bypass hook.

### Changed
- **Full Rollback**: Rolled back the entire code to a stable state before the weapon modifications were introduced.

### Removed
- Removed all traces of `getgc`, `Rapid Fire`, and weapon table modifications.

## [2.5.1] — 2026-12-08

### Added
- **Perk ESP with Text**: Added a BillboardGui above perk machines showing their names.

### Changed
- Fixed the color of Double Tap ESP to yellow.

## [2.5.0] — 2026-12-08

### Added
- **Perk ESP**: Added colored outlines for all perk machines.

## [2.3.2] — 2026-12-08

### Added
- **Double Points**: Added a toggle in the Main tab to try and multiply earned points.

### Changed
- Renamed "Fake Double Points" to just "Double Points" as the hack works locally.

## [2.3.0] — 2026-12-08

### Added
- **Fake Nuclear Bomb**: Experimental feature to kill all zombies via `ClientDiff` (Failed).
- **Fake Double Points**: Experimental feature trying to multiply points via `ClientDiff` (Success).

## [1.8.4] — 2026-12-08

### Added
- **Teleports Tab**: Fast travel for the Graduation map (Power, PaP, Key, Perks, Mystery Box).
- **Visual Perks System**: Fake perk icons in the HUD with correct ordering.
- **Aggressive Juggernog**: Experimental God Mode.

### Removed
- Removed Auto-Buy Perk (server rejects it).
- Removed server-side perk effects (Juggernog/Mule Kick) as they are client-side blocked.

## [1.3.0] — 2026-09-15

### Added
- Grondex Hub rebrand — new name, author label, and logo.
- Credits and About tabs with full project information.
- Circular progress bar and animated logo in the loader.
- FOV Changer, Rainbow Gun, Speed, and Noclip toggles.

### Changed
- Loader — fully redesigned loading screen.
- UI — reorganized into 6 tabs.
- Main — rewritten to read flags from `_G.LazarusFlags`.

### Fixed
- Zombie ESP no longer applies to player characters.
- Reload variables are reset properly when Infinite Ammo is active.

## [1.2.0] — 2026-09-15

### Added
- Animated loading screen and WindUI menu.
- Flag system (`_G.LazarusFlags`).

### Changed
- Split project into `loader.lua`, `main.lua`, and `ui.lua`.

## [1.1.0] — 2026-09-14

### Added
- Loader system (one link execution).

## [1.0.0] — 2026-09-14

### Added
- Instant Kill, Infinite Ammo, No Recoil, Zombie ESP, Box ESP, PaP ESP.

## Version Format

Versions follow MAJOR.MINOR.PATCH:

- MAJOR — big changes, may break compatibility (e.g., 3.0.0)
- MINOR — new features, backwards compatible (e.g., 2.5.0)
- PATCH — small bug fixes (e.g., 2.5.2)

Example: 3.0.0

## Types of Changes

- Added — new features
- Changed — changes in existing functionality
- Fixed — bug fixes
- Removed — removed features
- Deprecated — features that will be removed soon
- Security — security-related fixes