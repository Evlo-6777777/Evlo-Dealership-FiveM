# evlo-dealership

Standalone FiveM vehicle dealership with a showroom NPC, live 3D vehicle preview camera, category filtering, color swatches, stats bars, test drives, and clean purchase handling.

## Features

- Showroom NPC standing in front of **Premium Deluxe Motorsport** (`[E]` to enter)
- Live 3D showroom camera with instant model & color preview
- **32 vehicles included** across **Sports**, **Supercars**, **Motorcycles**, and **Coupes & Sedans**
- Live search bar and real-time vehicle stats read straight from game handling natives
- Built-in **Test Drive** timer (auto-cleans vehicle and returns player to the dealership)
- Server-side balance check with optional exports for ESX / QBCore / custom economies

## Installation

1. Copy `evlo-dealership` into your server `resources/` directory.
2. Add `ensure evlo-dealership` to `server.cfg`.
3. Adjust NPC location, showroom camera coordinates, or vehicles in `config.lua`.

## Configuration

| Option | Default | Description |
| --- | --- | --- |
| `DealerCfg.ShopName` | `'Premium Deluxe Motorsport'` | Title displayed in the top bar |
| `DealerCfg.InteractDistance` | `2.6` | Distance to the NPC to show the `[E]` prompt |
| `DealerCfg.TestDriveSeconds` | `60` | Duration of a test drive before returning |
| `DealerCfg.StartingBalance` | `250000` | Standalone fallback balance per player |

## Exports (Server-Side)

Connect your framework's bank/cash system:

```lua
exports['evlo-dealership']:SetBalance(source, amount)
local bal = exports['evlo-dealership']:GetBalance(source)
