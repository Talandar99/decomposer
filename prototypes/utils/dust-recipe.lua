local dust_tint_colors = {
	["iron-dust"] = { r = 0.38, g = 0.447, b = 0.49 },
	["copper-dust"] = { r = 0.575, g = 0.38, b = 0.292 },
	["holmium-dust"] = { r = 0.509, g = 0.362, b = 0.414 },
	["tungsten-dust"] = { r = 0.308, g = 0.237, b = 0.416 },
	["lithium-dust"] = { r = 0.439, g = 0.47, b = 0.417 },
	["gold-dust"] = { r = 0.653, g = 0.528, b = 0.301 },
	["lead-dust"] = { r = 0.359, g = 0.29, b = 0.234 },
	["zinc-dust"] = { r = 0.508, g = 0.558, b = 0.545 },
	["beryllium-dust"] = { r = 0.673, g = 0.778, b = 0.691 },
	["molybdenum-dust"] = { r = 0.689, g = 0.886, b = 0.938 },
}

function make_dust_recipe(item_name, dust_name, recipe_name, tech_name)
	local dust_color = dust_tint_colors[dust_name] or { r = 0.45, g = 0.45, b = 0.45 }
	local new_recipe = table.deepcopy(data.raw.recipe[recipe_name])

	new_recipe.name = recipe_name .. "-from-dust"
	new_recipe.enabled = false

	local base_recipe = data.raw.recipe[recipe_name]
	local recipe_local_name = base_recipe.localised_name
		or (data.raw.item[recipe_name] and { "item-name." .. recipe_name })
		or (data.raw.fluid[recipe_name] and { "fluid-name." .. recipe_name })
		or { "recipe-name." .. recipe_name }

	new_recipe.localised_name = {
		"recipe-name.dust-recipe-format",
		recipe_local_name,
		{ "item-name." .. dust_name },
	}

	if new_recipe.ingredients then
		for _, ingredient in ipairs(new_recipe.ingredients) do
			local ing_name = ingredient.name or ingredient[1]
			if ing_name == item_name then
				if ingredient.name then
					ingredient.name = dust_name
				else
					ingredient[1] = dust_name
				end
			end
		end
	end

	local base_item = data.raw.item[recipe_name] or data.raw.fluid[recipe_name]
	local overlay_icon = (new_recipe.icons and new_recipe.icons[1] and new_recipe.icons[1].icon)
		or new_recipe.icon
		or (base_item and base_item.icons and base_item.icons[1] and base_item.icons[1].icon)
		or (base_item and base_item.icon)

	new_recipe.icons = {
		{ icon = "__decomposer__/graphics/" .. dust_name .. ".png", icon_size = 64 },
		{
			icon = overlay_icon,
			icon_size = 64,
			scale = 0.3,
			shift = { 8, 8 },
		},
	}
	new_recipe.icon = new_recipe.icons[1].icon
	new_recipe.icon_size = 64

	new_recipe.crafting_machine_tint = {
		primary = { r = dust_color.r, g = dust_color.g, b = dust_color.b, a = 1.000 },
		secondary = { r = math.min(dust_color.r * 1.25, 1), g = math.min(dust_color.g * 1.25, 1), b = math.min(dust_color.b * 1.25, 1), a = 1.000 },
		tertiary = { r = dust_color.r, g = dust_color.g, b = dust_color.b, a = 1.000 },
		quaternary = { r = math.min(dust_color.r * 1.25, 1), g = math.min(dust_color.g * 1.25, 1), b = math.min(dust_color.b * 1.25, 1), a = 1.000 },
	}

	data:extend({ new_recipe })

	if tech_name then
		local tech = data.raw.technology[tech_name]
		if tech then
			tech.effects = tech.effects or {}
			table.insert(tech.effects, { type = "unlock-recipe", recipe = new_recipe.name })
		end
	end
end
