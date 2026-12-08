# Changelog

All notable changes to this project are documented in this file.

The format is based on Keep a Changelog, and this project adheres to Semantic Versioning.

## [1.8.0] — 2026-12-08

### Added
- **Teleports Tab**: New UI tab dedicated to fast travel.
  - Teleport to Mystery Box
  - Teleport to Pack-a-Punch
  - Teleport to Power Switch
  - Teleport to all Perk machines (Juggernog, Speed Cola, Double Tap, Quick Revive, Mule Kick)
- **Visual Perks System**: Added a new "Perks" tab to display fake perk icons in the HUD.
  - Added image IDs for all 5 classic perks (Quick Revive, Double Tap, Speed Cola, Juggernog, Mule Kick).
  - Logic to automatically clone the UI layout and sort icons (`LayoutOrder`) to match the original game.

### Changed
- `ui.lua` — Reorganized tabs to accommodate the new Teleports and Perks sections. Version bumped to 1.8.0.
- `main.lua` — Cleaned up experimental code. Added robust teleport functions (`TeleportTo` and `TeleportToPower`).

### Removed
- Removed experimental "Auto-Buy Perk" feature (via `ProximityPrompt`) as the game server rejects purchases made via teleport.
- Removed "Aggressive Juggernog" (God Mode) logic because the game server strictly controls player health and blocks client-side modifications. 
- Removed direct server-side perk effects (Juggernog/Mule Kick) as they cannot be forced purely from the client.

## [1.3.0] — 2026-09-15
(Остальной текст без изменений...)