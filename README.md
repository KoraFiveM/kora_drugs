> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# kora_drugs

Drug production, corner selling and dealers for the Kora framework, with an in-game Drug Creator for admins.

## Features

- Production chains: pick plants, then process them at lab and bench locations through recipe-driven steps (cocaine, crack, heroin, weed, meth and admin-made custom drugs).
- Drug Creator (`/drugCreator`, admin): a `kora_lib` NUI app that edits plants, step locations, recipes, selling prices and custom drugs live, stored in the database.
- Corner selling to passing NPCs with `/cornerSell`.
- Dealers with a stock shop and timed package deliveries for reputation and cash (`newdealer`, `deletedealer`, `dealers`, `dealergoto` admin commands).

## Requirements

- `kora_lib`
- `kora_core`
- `kora_sql`
- `kora_inventory`
- `kora_target`
- `kora_weathersync` (clock for dealer opening hours; without it dealers stay closed)
- A phone resource is optional, only for delivery mail

## Installation

1. Install with the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe) (the normal path), or copy this folder into your `resources` directory.
2. Start the requirements first, then `kora_drugs`. Tables (`kora_drugs`, `kora_drugs_deliveries`, `dealers`) are created automatically by `kora_sql`.
3. Add `ensure kora_drugs` to your `server.cfg` if you are not using the installer.

Bundled examples are added only when the `kora_drugs` table is first created. Set `Config.storage.exampleData = false` before first start to begin with an empty table. Deleted rows stay deleted across restarts.

## Configuration

Edit `shared/config.lua`, `constants.lua`, `recipes.lua`, `steps.lua`; most settings are managed live in the creator. Grant admins the ACE that `/drugCreator` needs. See [docs/configuration.md](.workspace/docs/configuration.md) and [docs/items.md](.workspace/docs/items.md) for the items to define.

Run `bash .workspace/test/run.sh` for the Lua tests.

Full documentation: [.workspace/docs/](.workspace/docs/index.md).

## Compatibility

`kora_drugs` `provide`s `qb-drugs`: the legacy `qb-drugs:GetDealers` and `qb-drugs:server:RequestConfig` names and delivery events are kept for older scripts. Optional delivery mail uses `qb-phone:sendNewMailToOffline` when such a phone is running.

## Credits

Derived from the QBCore `qb-drugs` resource.

## Licence

GPL-3.0, see [LICENSE](LICENSE). Upstream notice:

    QBCore Framework
    Copyright (C) 2021 Joshua Eger

    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>
