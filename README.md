# Roblox Number Format

A small module that makes numbers and times readable in Roblox interfaces.

| Call | Result |
| --- | --- |
| `NumberFormat.short(1234567)` | `1.2M` |
| `NumberFormat.commas(1234567)` | `1,234,567` |
| `NumberFormat.time(3725)` | `1:02:05` |

## Install

Add a **ModuleScript** named `NumberFormat` to `ReplicatedStorage` and paste in `NumberFormat.lua`.

```lua
local NumberFormat = require(game.ReplicatedStorage.NumberFormat)
label.Text = NumberFormat.short(coins)
```

`short` rounds down and supports K, M, B, T, Qa and Qi.

## License

MIT, see [LICENSE](LICENSE).
