local _, addon = ...
local C, D, L = addon.C, addon.D, addon.L

-- Lua
local _G = getfenv(0)

-- Mine
addon.CHANGELOG = [[
- Added support for WoW Forever.

### Menu

- [Forever] Added an option to hide the background texture.

NOTE: I didn't include the character or inspect frames because WoW Forever is rather simple, no upgrades, no gems, ilvl doesn't matter that much. Only enchants.
]]
