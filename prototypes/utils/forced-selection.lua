local selection_tint_colors = {
	["copper-bacteria"] = { r = 0.722, g = 0.497, b = 0.295 },
	["iron-bacteria"] = { r = 0.362, g = 0.529, b = 0.636 },
	["fermentation-bacteria"] = { r = 0.474, g = 0.581, b = 0.35 },
	["gold-bacteria"] = { r = 0.81, g = 0.66, b = 0.246 },
}

function make_accelerated_selection_recipe(ingredient_item)
	local item_color = selection_tint_colors[ingredient_item] or { r = 0.45, g = 0.5, b = 0.5 }
	local item_proto = data.raw.item[ingredient_item]
	local icon_path = (item_proto and item_proto.icons and item_proto.icons[1] and item_proto.icons[1].icon)
		or (item_proto and item_proto.icon)

	data:extend({
		{
			type = "recipe",
			name = "forced-selection-" .. ingredient_item,
			categories = { "decomposition" },
			subgroup = "forced-bacteria-selection",
			order = "b[agriculture]-n[forced-selection]-[" .. ingredient_item .. "]",
			localised_name = {
				"recipe-name.forced-selection",
				{ "item-name." .. ingredient_item },
			},
			icons = {
				--{
				--	icon = icon_path,
				--	icon_size = 64,
				--	scale = 0.25,
				--	shift = { -7, -8 },
				--	draw_background = true,
				--},
				--{
				--	icon = icon_path,
				--	icon_size = 64,
				--	scale = 0.25,
				--	shift = { 1, -7 },
				--	draw_background = true,
				--},
				{
					icon = icon_path,
					icon_size = 64,
					scale = 0.4,
					shift = { -8, -8 },
					draw_background = true,
				},
				{
					icon = "__decomposer__/graphics/lithic-bacteria.png",
					icon_size = 64,
					scale = 0.4,
					shift = { 8, 8 },
					draw_background = true,
				},
			},
			enabled = false,
			auto_recycle = false,
			energy_required = 5,
			ingredients = {
				{ type = "item", name = ingredient_item, amount = 4 },
				{ type = "item", name = "lithic-bacteria", amount = 1 },
			},
			results = {
				{
					type = "item",
					name = ingredient_item,
					amount = 1,
					shared_probability = { min = 0, max = 1 },
					independent_probability = 0.5,
					quality_change = 1,
				},
			},
			allow_productivity = true,
			main_product = ingredient_item,
			crafting_machine_tint = {
				primary = { r = item_color.r, g = item_color.g, b = item_color.b, a = 1.000 },
				secondary = { r = 0.459, g = 0.608, b = 0.562, a = 1.000 },
				tertiary = { r = item_color.r, g = item_color.g, b = item_color.b, a = 1.000 },
				quaternary = { r = 0.459, g = 0.608, b = 0.562, a = 1.000 },
			},
		},
	})

	if data.raw.technology["forced-selection"] then
		data.raw.technology["forced-selection"].effects = data.raw.technology["forced-selection"].effects or {}
		table.insert(data.raw.technology["forced-selection"].effects, {
			type = "unlock-recipe",
			recipe = "forced-selection-" .. ingredient_item,
		})
	end
end
