# Changelog

## 1.3.20261106-forever3

**This Forever port is retired. Use the official [Oribos Exchange by Erorus](https://www.curseforge.com/wow/addons/oribos-exchange) on CurseForge/WoWUp instead.**

- A notice opens on login (once per account) explaining that this port is no longer maintained and pointing to the official addon.
- The hourly price refresh and its automatic GitHub releases are stopped; the bundled prices are frozen.
- The What's New panel is removed.

## Unreleased

- An **options page** under Options > AddOns > Oribos Exchange, with a checkbox for every line (including the crafting cost), the coin style, and a toggle for the minimap button. Applying defaults restores every preference. `/oetooltip options` opens it.
- A **minimap button**: left-click opens the options page, right-click toggles tooltip prices, drag moves it, and its position is remembered. Hide it from the options page or with `/oetooltip minimap`.
- Selecting a recipe in the profession window now shows what its reagents cost at auction-house prices, what the item sells for after the 5% cut, and the profit as a percentage of cost, in the recipe panel just below the reagent list. Only basic reagents are priced, so optional and finishing reagents never change the figure. A reagent with no listing is marked and the profit is left out rather than overstated. `/oetooltip craft` toggles it; `quiet` includes it and `reset` brings it back.
- Hold Shift while hovering a stack to show the total value of the stack on the realm and region lines, marked `xN`. An open tooltip updates when Shift is pressed or released.
- A **What's New** panel opens once after a feature or fix release, with cards, icons and a stack-value preview. Data-only price refreshes leave the panel closed.
- Login chat now reports when the auction-house data was last synced and when the next sync is due.
- `/oetooltip whatsnew` reopens the What's New panel.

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
