local _, addon = ...
local C, D, L, LEM = addon.C, addon.D, addon.L, addon.LibEditMode

-- Lua
local _G = getfenv(0)
local next = _G.next

-- Mine
do
	local DEFAULT_PRESET
	local defaultIndex = 0

	if C_EditMode.GetEditModeDefaultLayout then
		defaultIndex = C_EditMode.GetEditModeDefaultLayout()
	elseif Constants.EditModeLayoutConsts then
		defaultIndex = Constants.EditModeLayoutConsts.EditModeDefaultLayout
	end

	for k, v in next, Enum.EditModePresetLayouts do
		if v == defaultIndex then
			DEFAULT_PRESET = k
		end
	end

	function addon:GetActiveLayoutName()
		return LEM:GetActiveLayoutName() or DEFAULT_PRESET
	end
end

LEM:RegisterCallback("create", function(newLayoutName, _, sourceLayoutName)
	if sourceLayoutName then
		addon:CopyTable(C.db.profile.layouts[sourceLayoutName], C.db.profile.layouts[newLayoutName])
	end
end)

LEM:RegisterCallback("delete", function(oldLayoutName)
	C.db.profile.layouts[oldLayoutName] = nil
end)

LEM:RegisterCallback("rename", function(oldLayoutName, newLayoutName)
	addon:CopyTable(C.db.profile.layouts[oldLayoutName], C.db.profile.layouts[newLayoutName])

	C.db.profile.layouts[oldLayoutName] = nil
end)

function addon:GetActionBarConfigForBar(name)
	return C.db.profile.layouts[addon:GetActiveLayoutName()].actionbars[name]
end

function addon:GetMicroMenuConfig()
	return C.db.profile.layouts[addon:GetActiveLayoutName()].micro_menu
end

function addon:GetBackpackConfig()
	return C.db.profile.layouts[addon:GetActiveLayoutName()].backpack
end

function addon:GetWidgetContainersConfig()
	return C.db.profile.layouts[addon:GetActiveLayoutName()].widget_containers
end

local function rgb(...)
	return addon:CreateColor(...)
end

D.global = {
	colors = {
		addon = rgb(28, 169, 201), -- #1CA9C9 (Crayola Pacific Blue)
		red = rgb(220, 68, 54), -- #DC4436 (7.5R 5/14)
		green = rgb(46, 172, 52), -- #2EAC34 (10GY 6/12)
		blue = rgb(38, 125, 206), -- #267DCE (5PB 5/12)
		yellow = rgb(246, 196, 66), -- #F6C442 (2.5Y 8/10)
		ilvl = {
			[  0] = rgb(220, 68, 54), -- #DC4436 (7.5R 5/14)
			[0.5] = rgb(246, 196, 66), -- #F6C442 (2.5Y 8/10)
			[  1] = rgb(255, 255, 255), -- #FFFFFF
		},
		gyr = {
			[  0] = rgb(46, 172, 52), -- #2EAC34 (10GY 6/12)
			[0.5] = rgb(246, 196, 66), -- #F6C442 (2.5Y 8/10)
			[  1] = rgb(220, 68, 54), -- #DC4436 (7.5R 5/14)
		},
		ryg = {
			[  0] = rgb(220, 68, 54), -- #DC4436 (7.5R 5/14)
			[0.5] = rgb(246, 196, 66), -- #F6C442 (2.5Y 8/10)
			[  1] = rgb(46, 172, 52), -- #2EAC34 (10GY 6/12)
		},
	},
	settings = {
		["**"] = { -- bar
			text = false,
			fade = false,
		},
		["MainActionBar"] = {
			textures = false,
		},
	},
}

D.profile = {
	actionbars = {
		enabled = false,
		desaturation = {
			unusable = false,
			oom = false,
		},
		equipped = {
			icon = true, -- .Border
			border = false, -- .NormalTexture
		},
		cast_vfx = true,
		short_hotkey = false,
		layouts = {
			["*"] = { -- layout
				["**"] = { -- bar
					hotkey = true,
					macro = true,
					fade = {
						enabled = false,
						combat = false,
						target = false,
						min_alpha = 0.25,
					},
				},
				["MainActionBar"] = {
					textures = {
						left_cap = "default", -- "", "ui-hud-actionbar-gryphon-left", "ui-hud-actionbar-wyvern-left"
						right_cap = "default", -- "", "ui-hud-actionbar-gryphon-right", "ui-hud-actionbar-wyvern-right"
					}
				},
				["ExtraAbilityContainer"] = { -- zone and extra
					textures = true,
				},
			},
		},
	},
	character_frame = {
		enabled = false,
		ilvl = true,
		upgrade = false,
		enhancements = true,
		missing_enhancements = {
			head = false,
			neck = false,
			shoulder = false,
			back = false,
			chest = false,
			wrist = false,
			main_hand = false,
			hands = false,
			waist = false,
			legs = false,
			feet = false,
			finger = false,
			trinket = false,
			secondary_hand = false,
		},
	},
	inspect_frame = {
		enabled = false,
		ilvl = true,
		upgrade = false,
		enhancements = true,
	},
	game_menu = {
		enabled = false,
		scale = 0.85,
	},
	mail = {
		enabled = false,
	},
	journey_frame = {
		enabled = false,
	},
	loot_frame = {
		enabled = false,
	},
	micro_menu = {
		enabled = false,
		helptips = true,
		buttons = {
			character = {
				tooltip = false,
			},
			-- spellbook = {
			-- },
			-- talent = {
			-- },
			-- achievement = {
			-- },
			quest = {
				tooltip = false,
			},
			-- housing = {
			-- },
			-- guild = {
			-- },
			lfd = {
				tooltip = false,
			},
			-- collection = {
			-- },
			ej = {
				tooltip = false,
			},
			-- store = {
			-- },
			main = {
				tooltip = false,
			},
			-- help = {
			-- },
		},
		layouts = {
			["*"] = { -- layout
				fade = {
					enabled = false,
					combat = false,
					target = false,
					min_alpha = 0.25,
				},
			},
		},
	},
	backpack = {
		enabled = false,
		layouts = {
			["*"] = { -- layout
				fade = {
					enabled = false,
					combat = false,
					target = false,
					min_alpha = 0.25,
				},
			},
		},
	},
	suggest_frame = {
		enabled = false,
	},
	tooltips = {
		enabled = false,
		count = false,
		id = false,
	},
	widget_containers = {
		enabled = false,
		layouts = {
			["*"] = { -- layout
				["UIWidgetTopCenterContainerFrame"] = {
					point = {point = "TOP", x = 0, y = -15},
				},
			},
		},
	},
	layouts = {
		["*"] = {
			actionbars = {
				["**"] = { -- bar
					hotkey = true,
					macro = true,
					fade = {
						enabled = false,
						combat = false,
						target = false,
						min_alpha = 0.25,
					},
				},
				["MainActionBar"] = {
					textures = {
						left_cap = "default", -- "", "ui-hud-actionbar-gryphon-left", "ui-hud-actionbar-wyvern-left"
						right_cap = "default", -- "", "ui-hud-actionbar-gryphon-right", "ui-hud-actionbar-wyvern-right"
					}
				},
				["ExtraAbilityContainer"] = { -- zone and extra
					textures = true,
				},
			},
			micro_menu = {
				fade = {
					enabled = false,
					combat = false,
					target = false,
					min_alpha = 0.25,
				},
			},
			backpack = {
				fade = {
					enabled = false,
					combat = false,
					target = false,
					min_alpha = 0.25,
				},
			},
			widget_containers = {
				["UIWidgetTopCenterContainerFrame"] = {
					point = {point = "TOP", x = 0, y = -15},
				},
			},
		},
	},
}
