local ore_tint_colors = {
	["stone"] = { r = 0.475, g = 0.401, b = 0.271 },
	["iron-ore"] = { r = 0.317, g = 0.404, b = 0.446 },
	["copper-ore"] = { r = 0.589, g = 0.325, b = 0.205 },
	["holmium-ore"] = { r = 0.561, g = 0.362, b = 0.388 },
	["tungsten-ore"] = { r = 0.304, g = 0.27, b = 0.436 },
	["lithium"] = { r = 0.445, g = 0.45, b = 0.38 },
	["beryllium-ore"] = { r = 0.393, g = 0.654, b = 0.529 },
	["molybdenum-ore"] = { r = 0.168, g = 0.48, b = 0.614 },
}

function make_ore_decomposition_recipe(ingredient_item, result_item, tech_name)
	local recipe_name = ingredient_item .. "-decomposition"
	local ore_color = ore_tint_colors[ingredient_item] or { r = 0.45, g = 0.5, b = 0.5 }

	local item_proto = data.raw.item[ingredient_item]
	local icon_path = (item_proto and item_proto.icons and item_proto.icons[1] and item_proto.icons[1].icon)
		or (item_proto and item_proto.icon)

	data:extend({
		{
			type = "recipe",
			name = recipe_name,
			categories = { "decomposition" },
			subgroup = "ore-bio-decomposition",
			order = "b[agriculture]-o[ore-bio-decomposition]-[" .. ingredient_item .. "]",
			localised_name = {
				"recipe-name.ore-bio-decomposition",
				{ "item-name." .. ingredient_item },
			},
			icons = {
				{ icon = "__decomposer__/graphics/lithic-bacteria.png", icon_size = 64 },
				{ icon = icon_path, icon_size = 64, scale = 0.3, shift = { 8, 8 } },
			},
			enabled = false,
			auto_recycle = false,
			energy_required = 5,
			ingredients = {
				{ type = "item", name = ingredient_item, amount = 5 },
				{ type = "item", name = "lithic-bacteria", amount = 1 },
				{ type = "fluid", name = "water", amount = 10 },
			},
			results = {
				{ type = "item", name = result_item, amount = 5 },
			},
			allow_productivity = true,
			crafting_machine_tint = {
				primary = { r = 0.459, g = 0.608, b = 0.562, a = 1.000 },
				secondary = { r = ore_color.r, g = ore_color.g, b = ore_color.b, a = 1.000 },
				tertiary = { r = 0.459, g = 0.608, b = 0.562, a = 1.000 },
				quaternary = { r = ore_color.r, g = ore_color.g, b = ore_color.b, a = 1.000 },
			},
		},
	})

	if tech_name then
		local tech = data.raw.technology[tech_name]
		if tech then
			tech.effects = tech.effects or {}
			table.insert(tech.effects, { type = "unlock-recipe", recipe = recipe_name })
		end
	end
end
