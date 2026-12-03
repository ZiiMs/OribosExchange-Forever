# Oribos Exchange — WoW Forever

Auction-house prices in item tooltips for **World of Warcraft: Forever** (interface `16001`), using Blizzard's Forever auction-house data.

This is a port of the retail addon by **Erorus**. The original addon is built for Midnight and ships retail-only price data; this fork adds Forever realms, Blizzard auction data generation, and an hourly refresh.

## Features

- Auction-house prices in item tooltips, outside the auction house too.
- Separate prices for every Forever auction house: `PvP`, `Normal`, `Roleplay`, `Roleplay PvP` × `Alliance`, `Horde`, `Neutral`.
- Region median line and auction-house line.
- The age of the price data appears on every item tooltip, coloured green while fresh, yellow and orange as it ages, and red once it is more than three days old. `/oetooltip age` hides it.
- Hold **Shift** while hovering a stack to see the **total value of the stack** instead of the per-item price: the realm and region lines are multiplied by the stack size and marked `xN` (for example `Realm x20`). The line updates when Shift is pressed or released without re-hovering.
- The **retirement notice** opens once per account and sends players to the official Oribos Exchange by Erorus on CurseForge/WoWUp. `/oetooltip migrate` reopens it.
- **Crafting cost** in the profession window: select a recipe and the panel shows the reagent cost at auction-house prices, the item's value after the 5% cut, and the profit with its percentage, just below the reagent list. Reagents with no listing are marked, and the profit is left out rather than guessed.
- **Options page** under Options > AddOns > Oribos Exchange, with a checkbox for every line including the crafting cost, plus a **minimap button** that opens it. Right-click the button to toggle tooltip prices, drag it to move it, or hide it from the page or with `/oetooltip minimap`.
- Login chat reports when the auction-house data was last synced and when the next sync is due.
- Copper precision (a 25-copper item shows as 25c, not 0s).
- Coin **icons** (gold/silver/copper) by default, showing only the denominations used. `/oetooltip coins` switches to text.
- A **retirement notice** opens once per account and sends players to the official Oribos Exchange by Erorus on CurseForge/WoWUp. `/oetooltip migrate` reopens it.
- Same data API for other addons: `OEMarketInfo(itemId, table)` and `OETooltip()`.

## Retired

This Forever port is **no longer maintained**. The hourly data refresh and automatic
GitHub releases have been stopped, so the price data shipped with this addon is
frozen at December 2026. Please install the official **Oribos Exchange** by
**Erorus** instead:

- [CurseForge](https://www.curseforge.com/wow/addons/oribos-exchange)
- Or search **Oribos Exchange** in WoWUp or the CurseForge app.

The official addon supports WoW Forever (the same CurseForge file lists both Retail
and Forever) and updates automatically. Your tooltip settings do not carry over.

## Install

This port is retired: new installs should use the [official addon](https://www.curseforge.com/wow/addons/oribos-exchange)
instead. The steps below remain for anyone still running an existing copy.

1. Download the zip from the [final release](https://github.com/ZiiMs/OribosExchange-Forever/releases/latest).
2. Extract the `OribosExchange` folder into:
   `World of Warcraft\_forever_\Interface\AddOns\`
3. Remove any other Oribos Exchange copy first; two folders with the same addon name conflict.
4. Fully restart WoW and make sure exactly one **Oribos Exchange** is enabled.

## Updating with WowUp

There are no more releases from this repository. Point WowUp at the official
[CurseForge project](https://www.curseforge.com/wow/addons/oribos-exchange) and
remove the `ZiiMs/OribosExchange-Forever` GitHub source, so it cannot reinstall
this retired copy.

## Commands

| Command | Effect |
| --- | --- |
| `/oetooltip` | List options |
| `/oetooltip options` | Open the options page |
| `/oetooltip minimap` | Show/hide the minimap button |
| `/oetooltip on` / `off` | Enable/disable tooltip changes |
| `/oetooltip coins` | Toggle coin icons / text |
| `/oetooltip age` | Toggle the data-age line |
| `/oetooltip market` | Toggle the auction-house price line |
| `/oetooltip region` | Toggle the region median line |
| `/oetooltip craft` | Toggle the crafting cost line in the profession window |
| `/oetooltip lastseen` | Toggle the "Last seen" line |
| `/oetooltip quiet` | Disable all extra lines |
| `/oetooltip reset` | Reset preferences |
| `/oetooltip migrate` | Reopen the notice about the official addon |
| `/oetooltip debug` | Print what loaded (realm, house, data age, sample price) |

## How the data gets here

- `tools/forever-data/build.js` downloads Blizzard's Forever auction data (US/EU/TW/KR; 12/12/6/6 auction houses).
- The data was written into `OribosExchange/dynamic/data.*.lua` and committed by the hourly refresh workflow. **Both the workflow and its Railway cron dispatcher have been removed**, so the data shipped here no longer changes.
- The addon selects the house from the realm ID (or the realm-name ruleset) and the player's faction. It only loads the file for the client's region.
- The retirement notice uses `OribosExchange/Migration.lua` and opens once per account (`OEMigrationNoticeSeen`).
- Prices are stored in copper; the tooltip uses `C_CurrencyInfo.GetCoinTextureString` so only the used coins are shown.

Data is a snapshot: the auction-house line is the 4-day median of the daily lowest listings, and the region line is the median across the region's auction houses. In this retired copy that snapshot never advances.

## Build it yourself

```sh
node tools/forever-data/build.js
```

The generator still works if you want a personal, self-refreshed copy: it writes to `OribosExchange/dynamic`, and you would need to run it yourself and repackage. See [tools/forever-data/README.md](tools/forever-data/README.md) for options. Nothing here schedules it any more.

Build a release zip on Windows:

```powershell
pwsh tools/package.ps1
```

## Credits & licence

- Original addon: **Erorus** - <https://undermine.exchange/>
- WoW Forever port: **ZiiMs**
- Price data comes from Blizzard's Forever auction API; this project is not affiliated with Blizzard Entertainment.
- Licensed under the **GNU Lesser General Public License v3.0**; see [LICENSE](LICENSE) and [LICENSE-GPL-3.0](LICENSE-GPL-3.0). The original addon is also distributed under LGPL-3.0.

Use at your own risk. Prices are third-party estimates and can be stale or missing.
