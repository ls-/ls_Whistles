local _, addon = ...
local C, D, L = addon.C, addon.D, addon.L

-- Lua
local _G = getfenv(0)
local next = _G.next

-- Mine
function addon:Modernize(data, name, key)
	if not data.version then return end

	if key == "profile" then
		-- ->120107.02
		if data.version < 12010702 then
			local temp = {}

			if data.actionbars and data.actionbars.layouts then
				for layoutName, layoutData in next, data.actionbars.layouts do
					if not temp[layoutName] then
						temp[layoutName] = {}
					end

					if not temp[layoutName].actionbars then
						temp[layoutName].actionbars = {}
					end

					addon:CopyTable(layoutData, temp[layoutName].actionbars)
				end

				data.actionbars.layouts = nil
			end

			if data.backpack and data.backpack.layouts then
				for layoutName, layoutData in next, data.backpack.layouts do
					if not temp[layoutName] then
						temp[layoutName] = {}
					end

					if not temp[layoutName].backpack then
						temp[layoutName].backpack = {}
					end

					addon:CopyTable(layoutData, temp[layoutName].backpack)
				end

				data.backpack.layouts = nil
			end

			if data.micro_menu and data.micro_menu.layouts then
				for layoutName, layoutData in next, data.micro_menu.layouts do
					if not temp[layoutName] then
						temp[layoutName] = {}
					end

					if not temp[layoutName].micro_menu then
						temp[layoutName].micro_menu = {}
					end

					addon:CopyTable(layoutData, temp[layoutName].micro_menu)
				end

				data.micro_menu.layouts = nil
			end

			if data.widget_containers and data.widget_containers.layouts then
				for layoutName, layoutData in next, data.widget_containers.layouts do
					if not temp[layoutName] then
						temp[layoutName] = {}
					end

					if not temp[layoutName].widget_containers then
						temp[layoutName].widget_containers = {}
					end

					addon:CopyTable(layoutData, temp[layoutName].widget_containers)
				end

				data.widget_containers.layouts = nil
			end

			if not data.layouts then
				data.layouts = {}
			end

			addon:CopyTable(temp, data.layouts)

			data.version = 12010702
		end
	end
end
