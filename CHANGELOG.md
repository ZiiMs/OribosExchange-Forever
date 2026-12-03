# Changelog

- The **retirement notice** opens once per account and sends players to the official Oribos Exchange by Erorus on CurseForge/WoWUp. `/oetooltip migrate` reopens it. The addon's hourly price refresh, GitHub release workflow and Railway cron dispatcher have been removed, and the bundled prices are frozen.

## 1.3.20261106-forever3

**This Forever port is retired. Use the official [Oribos Exchange by Erorus](https://www.curseforge.com/wow/addons/oribos-exchange) on CurseForge/WoWUp instead.**

- A notice opens on login (once per account) explaining that this port is no longer maintained and pointing to the official addon. `/oetooltip migrate` reopens it.
- The hourly price refresh and its automatic GitHub releases are stopped: the refresh workflow, the Railway cron dispatcher and the refresh health check are removed, so the bundled prices no longer update.
- The What's New panel is removed; its last release notes stay in this changelog.
- The login chat message now reports the retirement instead of the next data sync.

## Unreleased

- Price data now comes from Blizzard's Forever auction API instead of Undermine Exchange. The 4-day median and last-seen lines are rebuilt from a rolling history kept by the refresh workflow; the first refresh after a cache miss has one day of history.
- Price data now refreshes hourly instead of every three hours.
- Hold Shift while hovering a stack to show the total value of the stack on the realm and region lines, marked `xN`. An open tooltip updates when Shift is pressed or released.
- A **What's New** panel opens once after a feature or fix release, with cards, icons and a stack-value preview. Data-only price refreshes leave the panel closed.
- Login chat now reports when the auction-house data was last synced and when the next sync is due.
- `/oetooltip whatsnew` reopens the What's New panel.
- The crafting cost block in the profession window now carries a small, faded **Oribos Exchange** title so it is clear which addon adds the numbers.
- Item tooltips now always show how old the price data is, coloured green while fresh, yellow and orange as it ages, and red once it is more than three days old. `/oetooltip age` still hides the line.
- The crafting cost line no longer goes missing for the rest of the session when another add-on asks for a recipe before its profession is open. A schematic the client does not have yet is asked for again on the next lookup instead of being remembered as unavailable.
- The minimap button now stays under the cursor while dragged when the UI scale is not 1, instead of jumping away because the cursor and the minimap were compared in different coordinate spaces.
- Turning **Show prices in tooltips** back on in the options page now re-enables the line checkboxes immediately, instead of leaving them greyed out until the panel is reopened.

## 1.3.20261106-forever2

- Fixed item-level entries hiding the base item price on Forever. If an item-level variant has only a region price, the addon now falls back to the base auction-house price instead of showing nothing (for example Yorgen Bracers).
- `/oetooltip debug <item link>` now reports the item ID, every data key for it, and each key's market/region price.
- The data generator skips level entries that have no auction-house price, so they cannot shadow the base item price and the data files are smaller.

## 1.3.20261106-forever1

First WoW Forever release.

- Addon interface `16001` for WoW Forever 1.60.1.
- Generate Forever price data for US, EU, TW and KR (`usf`/`euf`/`twf`/`krf`), covering all 36 auction houses (PvP / Normal / Roleplay / Roleplay PvP × Alliance / Horde / Neutral).
- Select the auction house by realm ID, with a ruleset + faction fallback for beta/test realms.
- Copper-precision prices and coin icons by default; `/oetooltip coins` switches to text.
- `/oetooltip debug` and the `OETooltipDebug` saved variable for diagnostics.
- `tools/forever-data/build.js` data generator and a 3-hour GitHub Actions refresh.
- Each data refresh publishes a new timestamped addon version and GitHub release, so addon managers such as WowUp can detect updates.
