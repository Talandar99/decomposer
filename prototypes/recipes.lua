data:extend({
	{
		type = "item-subgroup",
		name = "decomposition-products",
		group = "intermediate-products",
		order = "m-ac",
	},
	{
		type = "item-subgroup",
		name = "salted-products",
		group = "intermediate-products",
		order = "n-a",
	},
})
data:extend({
	{
		type = "item-subgroup",
		name = "ore-bio-decomposition",
		group = "intermediate-products",
		order = "m-ab",
	},
})
data:extend({
	{
		type = "item-subgroup",
		name = "forced-bacteria-selection",
		group = "intermediate-products",
		order = "m-aa",
	},
})

require("prototypes.utils.salt-preservation")
require("prototypes.utils.ore-decomposition")
require("prototypes.utils.forced-selection")
require("prototypes.utils.dust-recipe")

salt_preservation_recipe("raw-fish")
salt_preservation_recipe("pentapod-egg")
salt_preservation_recipe("biter-egg")
make_ore_decomposition_recipe("stone", "sand", "__base__/graphics/icons/stone.png")

-- iron
make_ore_decomposition_recipe("iron-ore", "iron-dust", "lithic-decomposition")
make_dust_recipe("iron-ore", "iron-dust", "iron-plate", "lithic-decomposition")

-- copper
make_ore_decomposition_recipe("copper-ore", "copper-dust", "lithic-decomposition")
make_dust_recipe("copper-ore", "copper-dust", "copper-plate", "lithic-decomposition")

-- holmium
make_ore_decomposition_recipe("holmium-ore", "holmium-dust", "exotic-lithic-decomposition")
make_dust_recipe("holmium-ore", "holmium-dust", "holmium-solution", "exotic-lithic-decomposition")

-- tungsten
make_ore_decomposition_recipe("tungsten-ore", "tungsten-dust", "exotic-lithic-decomposition")
make_dust_recipe("tungsten-ore", "tungsten-dust", "tungsten-plate", "exotic-lithic-decomposition")
make_dust_recipe("tungsten-ore", "tungsten-dust", "tungsten-carbide", "exotic-lithic-decomposition")

make_accelerated_selection_recipe("copper-bacteria")
make_accelerated_selection_recipe("iron-bacteria")
make_accelerated_selection_recipe("fermentation-bacteria")
make_accelerated_selection_recipe("green-algae")

-- lithium
make_ore_decomposition_recipe("lithium", "lithium-dust", "exotic-lithic-decomposition")
make_dust_recipe("lithium", "lithium-dust", "lithium-plate", "exotic-lithic-decomposition")

-- lithic bacteria
data:extend({
	{
		type = "recipe",
		name = "fermentation-bacteria",
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-eaa[fermentation-bacteria]",
		enabled = false,
		allow_productivity = true,
		energy_required = 1,
		ingredients = {
			{ type = "item", name = "raw-fish", amount = 5 },
			{ type = "item", name = "spoilage", amount = 30 },
			{ type = "fluid", name = "water", amount = 100 },
		},
		results = {
			{
				type = "item",
				name = "fermentation-bacteria",
				amount = 1,
				independent_probability = 0.1,
				shared_probability = { min = 0, max = 1 },
			},
			{ type = "item", name = "spoilage", amount = 5 },
		},
		main_product = "fermentation-bacteria",
		crafting_machine_tint = {
			primary = { r = 0.474, g = 0.581, b = 0.35, a = 1.000 },
			secondary = { r = 0.569, g = 0.697, b = 0.42, a = 1.000 },
			tertiary = { r = 0.474, g = 0.581, b = 0.35, a = 1.000 },
			quaternary = { r = 0.569, g = 0.697, b = 0.42, a = 1.000 },
		},
	},
	{
		type = "recipe",
		name = "fermentation-bacteria-cultivation",
		icons = {
			{ icon = "__decomposer__/graphics/fermentation-bacteria-cultivation.png", icon_size = 64 },
			{ icon = "__base__/graphics/icons/fish.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-eab[fermentation-bacteria-cultivation]",
		enabled = false,
		allow_productivity = true,
		energy_required = 4,
		ingredients = {
			{ type = "item", name = "fermentation-bacteria", amount = 1 },
			{ type = "item", name = "raw-fish", amount = 1 },
		},
		results = {
			{
				type = "item",
				name = "fermentation-bacteria",
				amount = 12,
				reset_freshness_on_craft = true,
			},
		},
		crafting_machine_tint = {
			primary = { r = 0.474, g = 0.512, b = 0.273, a = 1.000 },
			secondary = { r = 0.543, g = 0.521, b = 0.361, a = 1.000 },
			tertiary = { r = 0.474, g = 0.512, b = 0.273, a = 1.000 },
			quaternary = { r = 0.543, g = 0.521, b = 0.361, a = 1.000 },
		},
		show_amount_in_title = false,
	},
	{
		type = "recipe",
		name = "fermentation-bacteria-cultivation-fermented-fish",
		icons = {
			{ icon = "__decomposer__/graphics/fermentation-bacteria-cultivation.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/fermented-fish.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "decomposition" },
		surface_conditions = {},
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-eab[fermentation-bacteria-cultivation]",
		enabled = false,
		allow_productivity = true,
		energy_required = 4,
		ingredients = {
			{ type = "item", name = "fermentation-bacteria", amount = 1 },
			{ type = "item", name = "fermented-fish", amount = 1 },
		},
		results = {
			{
				type = "item",
				name = "fermentation-bacteria",
				amount = 16,
				reset_freshness_on_craft = true,
			},
		},
		crafting_machine_tint = {
			primary = { r = 0.474, g = 0.512, b = 0.273, a = 1.000 },
			secondary = { r = 0.542, g = 0.549, b = 0.312, a = 1.000 },
			tertiary = { r = 0.474, g = 0.512, b = 0.273, a = 1.000 },
			quaternary = { r = 0.542, g = 0.549, b = 0.312, a = 1.000 },
		},
		show_amount_in_title = false,
	},
	{
		type = "recipe",
		name = "lithic-bacteria",
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-eba[lithic-bacteria]",
		enabled = false,
		allow_productivity = true,
		energy_required = 1,
		ingredients = {
			{ type = "item", name = "fermentation-bacteria", amount = 20 },
			{ type = "item", name = "iron-ore", amount = 5 },
			{ type = "item", name = "nutrients", amount = 20 },
			{ type = "fluid", name = "water", amount = 100 },
		},
		results = {
			{
				type = "item",
				name = "lithic-bacteria",
				amount = 1,
				independent_probability = 0.1,
				shared_probability = { min = 0, max = 1 },
			},
			{ type = "item", name = "spoilage", amount = 5 },
		},
		main_product = "lithic-bacteria",
		crafting_machine_tint = {
			primary = { r = 0.459, g = 0.608, b = 0.562, a = 1.000 },
			secondary = { r = 0.551, g = 0.73, b = 0.674, a = 1.000 },
			tertiary = { r = 0.459, g = 0.608, b = 0.562, a = 1.000 },
			quaternary = { r = 0.551, g = 0.73, b = 0.674, a = 1.000 },
		},
	},
	{
		type = "recipe",
		name = "lithic-bacteria-cultivation",
		icons = {
			{ icon = "__decomposer__/graphics/lithic-bacteria-cultivation.png", icon_size = 64 },
			{ icon = "__base__/graphics/icons/iron-ore.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-ebb[lithic-bacteria-cultivation]",
		enabled = false,
		allow_productivity = true,
		energy_required = 4,
		ingredients = {
			{ type = "item", name = "fermentation-bacteria", amount = 2 },
			{ type = "item", name = "lithic-bacteria", amount = 1 },
			{ type = "item", name = "nutrients", amount = 20 },
		},
		results = {
			{
				type = "item",
				name = "lithic-bacteria",
				amount = 4,
				reset_freshness_on_craft = true,
			},
		},
		crafting_machine_tint = {
			primary = { r = 0.459, g = 0.559, b = 0.469, a = 1.000 },
			secondary = { r = 0.317, g = 0.404, b = 0.446, a = 1.000 },
			tertiary = { r = 0.459, g = 0.559, b = 0.469, a = 1.000 },
			quaternary = { r = 0.317, g = 0.404, b = 0.446, a = 1.000 },
		},
		show_amount_in_title = false,
	},
	{
		type = "recipe",
		name = "lithic-bacteria-cultivation-asteroid",
		icons = {
			{ icon = "__decomposer__/graphics/lithic-bacteria-cultivation.png", icon_size = 64 },
			{
				icon = "__space-age__/graphics/icons/metallic-asteroid-chunk.png",
				icon_size = 64,
				scale = 0.3,
				shift = { 8, 8 },
			},
		},
		categories = { "decomposition" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-ebc[lithic-bacteria-cultivation-asteroid]",
		enabled = false,
		allow_productivity = true,
		energy_required = 4,
		ingredients = {
			{ type = "item", name = "lithic-bacteria", amount = 2 },
			{ type = "item", name = "metallic-asteroid-chunk", amount = 1 },
		},
		results = {
			{
				type = "item",
				name = "lithic-bacteria",
				amount = 4,
				reset_freshness_on_craft = true,
			},
		},
		crafting_machine_tint = {
			primary = { r = 0.459, g = 0.559, b = 0.469, a = 1.000 },
			secondary = { r = 0.417, g = 0.364, b = 0.396, a = 1.000 },
			tertiary = { r = 0.459, g = 0.559, b = 0.469, a = 1.000 },
			quaternary = { r = 0.417, g = 0.364, b = 0.396, a = 1.000 },
		},
		show_amount_in_title = false,
	},
	{
		type = "recipe",
		name = "fermented-fish",
		categories = { "decomposition" },
		subgroup = "decomposition-products",
		order = "a[seeds]-c[wood-spoiling]",
		auto_recycle = false,
		enabled = false,
		allow_productivity = true,
		energy_required = 10,
		ingredients = {
			{ type = "item", name = "salted-raw-fish", amount = 10 },
			{ type = "item", name = "fermentation-bacteria", amount = 5 },
		},
		results = {
			{ type = "item", name = "fermented-fish", amount = 10 },
		},
		crafting_machine_tint = {
			primary = { r = 0.542, g = 0.549, b = 0.312, a = 1.000 },
			secondary = { r = 0.65, g = 0.659, b = 0.374, a = 1.000 },
			tertiary = { r = 0.542, g = 0.549, b = 0.312, a = 1.000 },
			quaternary = { r = 0.65, g = 0.659, b = 0.374, a = 1.000 },
		},
	},
	{
		type = "recipe",
		name = "nutrients-spoiling",
		icons = {
			{ icon = "__decomposer__/graphics/nutrients-spoiling.png", icon_size = 64 },
		},
		categories = { "decomposition" },
		subgroup = "decomposition-products",
		order = "c[nutrients]-a[zspoilage]",
		enabled = false,
		auto_recycle = false,
		allow_productivity = false,
		energy_required = 0.1,
		ingredients = {
			{ type = "item", name = "nutrients", amount = 10 },
		},
		results = { { type = "item", name = "spoilage", amount = 20 } },
		crafting_machine_tint = {
			primary = { r = 0.261, g = 0.299, b = 0.151, a = 1.000 },
			secondary = { r = 0.408, g = 0.36, b = 0.248, a = 1.000 },
			tertiary = { r = 0.261, g = 0.299, b = 0.151, a = 1.000 },
			quaternary = { r = 0.408, g = 0.36, b = 0.248, a = 1.000 },
		},
	},
	{
		type = "recipe",
		name = "nutrients-from-spoilage-methane",
		icons = {
			{ icon = "__decomposer__/graphics/methane.png", icon_size = 64 },
			{ icon = "__space-age__/graphics/icons/nutrients-from-spoilage.png", icon_size = 64 },
		},
		categories = { "organic" },
		subgroup = "decomposition-products",
		order = "c[nutrients]-c[nutrients-from-spoilage-methane]",
		enabled = false,
		auto_recycle = false,
		allow_productivity = true,
		energy_required = 2,
		ingredients = {
			{ type = "item", name = "spoilage", amount = 20 },
			{ type = "fluid", name = "methane", amount = 5 },
		},
		results = { { type = "item", name = "nutrients", amount = 2, percent_spoiled = 0.6 } },
		crafting_machine_tint = {
			primary = { r = 0.5, g = 0.8, b = 0.1, a = 1.000 },
			secondary = { r = 0.649, g = 0.636, b = 0.605, a = 1.000 },
			tertiary = { r = 0.5, g = 0.8, b = 0.1, a = 1.000 },
			quaternary = { r = 0.649, g = 0.636, b = 0.605, a = 1.000 },
		},
	},
	--	{
	--		type = "recipe",
	--		name = "pelagos-science-pack",
	--		categories = "decomposition",
	--		subgroup = "science-pack",
	--		surface_conditions = {
	--			{
	--				property = "pressure",
	--				min = 1809,
	--				max = 1809,
	--			},
	--		},
	--		enabled = false,
	--		ingredients = {
	--			{ type = "item", name = "coconut-sealant", amount = 2 },
	--			{ type = "item", name = "engine-unit", amount = 1 },
	--			{ type = "item", name = "fermentation-bacteria", amount = 3 },
	--			{ type = "item", name = "activated-carbon", amount = 1 },
	--			{ type = "item", name = "titanium-dust", amount = 1 },
	--		},
	--		energy_required = 8,
	--		results = { { type = "item", name = "pelagos-science-pack", amount = 2 } },
	--		allow_productivity = true,
	--		crafting_machine_tint = {
	--			primary = { r = 0.39, g = 0.48, b = 0.26, a = 1.000 },
	--			secondary = { r = 0.49, g = 0.58, b = 0.36, a = 1.000 },
	--			tertiary = { r = 0.39, g = 0.48, b = 0.26, a = 1.000 },
	--			quaternary = { r = 0.49, g = 0.58, b = 0.36, a = 1.000 },
	--		},
	--	},
	{
		type = "recipe",
		name = "decomposer",
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-a[fermentation-bacteria]",
		enabled = false,
		surface_conditions = {
			{
				property = "pressure",
				min = 2000,
				max = 2000,
			},
		},
		allow_productivity = true,
		energy_required = 30,
		ingredients = {
			{ type = "item", name = "fermentation-bacteria", amount = 5 },
			{ type = "item", name = "spoilage", amount = 50 },
			{ type = "item", name = "wood", amount = 50 },
			{ type = "item", name = "iron-plate", amount = 20 },
			{ type = "item", name = "biochamber", amount = 1 },
		},
		results = {
			{ type = "item", name = "decomposer", amount = 1 },
		},
		crafting_machine_tint = {
			primary = { r = 0.331, g = 0.299, b = 0.26, a = 1.000 },
			secondary = { r = 0.397, g = 0.359, b = 0.312, a = 1.000 },
			tertiary = { r = 0.331, g = 0.299, b = 0.26, a = 1.000 },
			quaternary = { r = 0.397, g = 0.359, b = 0.312, a = 1.000 },
		},
	},
})

local green_algae_icon = "__decomposer__/graphics/oxygen-bacteria.png"
local oxygen_icon = "__decomposer__/graphics/oxygen.png"

data:extend({
	{
		type = "recipe",
		name = "green-algae",
		icons = {
			{ icon = green_algae_icon, icon_size = 64 },
			{
				icon = "__decomposer__/graphics/fermentation-bacteria.png",
				icon_size = 64,
				scale = 0.3,
				shift = { 8, 8 },
			},
		},
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-eac[green-algae]",
		enabled = false,
		allow_productivity = false,
		energy_required = 4,
		ingredients = {
			{ type = "item", name = "fermentation-bacteria", amount = 2 },
			{ type = "item", name = "nutrients", amount = 40 },
			{ type = "fluid", name = "water", amount = 100 },
		},
		results = {
			{
				type = "item",
				name = "green-algae",
				amount = 1,
				independent_probability = 0.5,
				shared_probability = { min = 0, max = 1 },
			},
		},
		main_product = "green-algae",
	},
	{
		type = "recipe",
		name = "green-algae-cultivation-low-solar",
		icons = {
			{ icon = "__decomposer__/graphics/oxygen-bacteria-cultivation.png", icon_size = 64 },
			{
				icon = "__base__/graphics/icons/signal/signal-sun.png",
				tint = { r = 0.55, g = 0.55, b = 0.55, a = 1 },
				scale = 0.4,
				shift = { -10, -10 },
			},
		},
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-ead[green-algae-cultivation]",
		enabled = false,
		surface_conditions = {
			{
				property = "solar-power",
				min = 0,
				max = 49,
			},
		},
		allow_productivity = true,
		maximum_productivity = 3,
		energy_required = 30,
		ingredients = {
			{ type = "item", name = "green-algae", amount = 1 },
			{ type = "item", name = "nutrients", amount = 100 },
			{ type = "fluid", name = "water", amount = 80 },
		},
		results = {
			{ type = "item", name = "green-algae", amount = 40, reset_freshness_on_craft = true },
		},
		main_product = "green-algae",
		show_amount_in_title = false,
	},
	{
		type = "recipe",
		name = "green-algae-cultivation-mid-solar",
		icons = {
			{ icon = "__decomposer__/graphics/oxygen-bacteria-cultivation.png", icon_size = 64 },
			{
				icon = "__base__/graphics/icons/signal/signal-sun.png",
				scale = 0.4,
				shift = { -10, -10 },
			},
		},
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-eae[green-algae-cultivation]",
		enabled = false,
		surface_conditions = {
			{
				property = "solar-power",
				min = 50,
				max = 299,
			},
		},
		allow_productivity = true,
		maximum_productivity = 3,
		energy_required = 10,
		ingredients = {
			{ type = "item", name = "green-algae", amount = 1 },
			{ type = "item", name = "nutrients", amount = 100 },
			{ type = "fluid", name = "water", amount = 100 },
		},
		results = {
			{ type = "item", name = "green-algae", amount = 50, reset_freshness_on_craft = true },
		},
		main_product = "green-algae",
		show_amount_in_title = false,
	},
	{
		type = "recipe",
		name = "green-algae-cultivation-high-solar",
		icons = {
			{ icon = "__decomposer__/graphics/oxygen-bacteria-cultivation.png", icon_size = 64 },
			{
				icon = "__base__/graphics/icons/signal/signal-sun.png",
				tint = { r = 1, g = 0.85, b = 0.2, a = 1 },
				scale = 0.4,
				shift = { -10, -10 },
			},
		},
		categories = { "decomposition", "organic" },
		subgroup = "agriculture-processes",
		order = "b[agriculture]-d[bacteria]-eaf[green-algae-cultivation]",
		enabled = false,
		surface_conditions = {
			{
				property = "solar-power",
				min = 300,
			},
		},
		allow_productivity = true,
		maximum_productivity = 3,
		energy_required = 3,
		ingredients = {
			{ type = "item", name = "green-algae", amount = 1 },
			{ type = "item", name = "nutrients", amount = 100 },
			{ type = "fluid", name = "water", amount = 120 },
		},
		results = {
			{ type = "item", name = "green-algae", amount = 60, reset_freshness_on_craft = true },
		},
		main_product = "green-algae",
		show_amount_in_title = false,
	},
	{
		type = "recipe",
		name = "green-algae-oxygen-production",
		icons = {
			{ icon = oxygen_icon, icon_size = 64 },
			{ icon = green_algae_icon, icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "decomposition" },
		subgroup = "fluid-recipes",
		order = "d[other-chemistry]-d[green-algae]",
		enabled = false,
		allow_productivity = true,
		energy_required = 4,
		ingredients = {
			{ type = "item", name = "green-algae", amount = 1 },
			{ type = "fluid", name = "water", amount = 50 },
		},
		results = {
			{ type = "fluid", name = "oxygen", amount = 40 },
			{
				type = "item",
				name = "green-algae",
				amount = 1,
				independent_probability = 0.5,
				reset_freshness_on_craft = true,
			},
		},
		main_product = "oxygen",
	},
	{
		type = "recipe",
		name = "nutrients-from-spoilage-oxygen",
		icons = {
			{ icon = "__space-age__/graphics/icons/nutrients.png", icon_size = 64 },
			{ icon = oxygen_icon, icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "organic" },
		subgroup = "decomposition-products",
		order = "c[nutrients]-d[nutrients-from-spoilage-oxygen]",
		enabled = false,
		auto_recycle = false,
		allow_productivity = true,
		energy_required = 2,
		ingredients = {
			{ type = "item", name = "spoilage", amount = 20 },
			{ type = "fluid", name = "oxygen", amount = 5 },
		},
		results = {
			{ type = "item", name = "nutrients", amount = 2, percent_spoiled = 0.6 },
		},
	},
	{
		type = "recipe",
		name = "nutrients-from-spoilage-methane-oxygen",
		icons = {
			{ icon = "__space-age__/graphics/icons/nutrients.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/methane.png", icon_size = 64, scale = 0.3, shift = { -8, 8 } },
			{ icon = oxygen_icon, icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "organic" },
		subgroup = "decomposition-products",
		order = "c[nutrients]-e[nutrients-from-spoilage-methane-oxygen]",
		enabled = false,
		auto_recycle = false,
		allow_productivity = true,
		energy_required = 2,
		ingredients = {
			{ type = "item", name = "spoilage", amount = 40 },
			{ type = "fluid", name = "oxygen", amount = 10 },
			{ type = "fluid", name = "methane", amount = 10 },
		},
		results = {
			{ type = "item", name = "nutrients", amount = 4, percent_spoiled = 0.75 },
		},
	},
})
-- decomposing stuff into dust
data:extend({
	{
		type = "recipe",
		name = "salt-water-decomposition",
		categories = { "decomposition" },
		subgroup = "agriculture-processes",
		icons = {
			{ icon = "__decomposer__/graphics/lithic-bacteria.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/salt-water.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},

		enabled = false,
		auto_recycle = false,
		energy_required = 5,
		ingredients = {
			{ type = "item", name = "lithic-bacteria", amount = 1 },
			{ type = "fluid", name = "salt-water", amount = 100 },
		},
		results = {
			{ type = "item", name = "salt", amount = 1 },
			{ type = "fluid", name = "water", amount = 100 },
		},
		allow_productivity = true,
		crafting_machine_tint = {
			primary = { r = 0.381, g = 0.61, b = 0.674, a = 1.000 },
			secondary = { r = 0.594, g = 0.648, b = 0.658, a = 1.000 },
			tertiary = { r = 0.381, g = 0.61, b = 0.674, a = 1.000 },
			quaternary = { r = 0.594, g = 0.648, b = 0.658, a = 1.000 },
		},
	},
})
data:extend({
	{
		type = "recipe",
		name = "organic-sludge-from-spoilage",
		categories = { "decomposition", "organic" },
		icons = {
			{ icon = "__decomposer__/graphics/organic-sludge.png", icon_size = 64 },
			{ icon = "__space-age__/graphics/icons/spoilage.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		enabled = false,
		energy_required = 2,
		ingredients = {
			{ type = "fluid", name = "water", amount = 25 },
			{ type = "item", name = "spoilage", amount = 50 },
		},
		results = {
			{ type = "fluid", name = "organic-sludge", amount = 50 },
		},
		main_product = "organic-sludge",
		crafting_machine_tint = {
			primary = { r = 0.256, g = 0.259, b = 0.121, a = 1.000 },
			secondary = { r = 0.408, g = 0.36, b = 0.248, a = 1.000 },
			tertiary = { r = 0.256, g = 0.259, b = 0.121, a = 1.000 },
			quaternary = { r = 0.408, g = 0.36, b = 0.248, a = 1.000 },
		},
		subgroup = "decomposition-products",
		allow_productivity = false,
		maximum_productivity = 0,
		allow_quality = false,
		auto_recycle = false,
	},

	{
		type = "recipe",
		name = "spoilage-from-organic-sludge",
		categories = { "decomposition", "organic" },
		subgroup = "decomposition-products",
		icons = {
			{ icon = "__space-age__/graphics/icons/spoilage.png", icon_size = 64 },
			{
				icon = "__decomposer__/graphics/organic-sludge.png",
				icon_size = 64,
				scale = 0.3,
				shift = { 8, 8 },
			},
		},
		enabled = false,
		energy_required = 2,
		ingredients = {
			{ type = "fluid", name = "organic-sludge", amount = 50 },
		},
		results = {
			{ type = "item", name = "spoilage", amount = 50 },
		},
		main_product = "spoilage",
		crafting_machine_tint = {
			primary = { r = 0.408, g = 0.36, b = 0.248, a = 1.000 },
			secondary = { r = 0.256, g = 0.259, b = 0.121, a = 1.000 },
			tertiary = { r = 0.408, g = 0.36, b = 0.248, a = 1.000 },
			quaternary = { r = 0.256, g = 0.259, b = 0.121, a = 1.000 },
		},
		allow_productivity = false,
		maximum_productivity = 0,
		allow_quality = false,
		auto_recycle = false,
	},
})
data:extend({
	{
		type = "recipe",
		name = "molten-iron-from-dust-salt",
		icons = {
			{ icon = "__decomposer__/graphics/iron-dust.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/salt.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "metallurgy" },
		subgroup = "vulcanus-processes",
		order = "a[melting]-b[molten-iron-dust-salt]",
		crafting_machine_tint = {
			primary = { r = 0.38, g = 0.447, b = 0.49, a = 1.000 },
			secondary = { r = 0.594, g = 0.648, b = 0.658, a = 1.000 },
			tertiary = { r = 0.38, g = 0.447, b = 0.49, a = 1.000 },
			quaternary = { r = 0.594, g = 0.648, b = 0.658, a = 1.000 },
		},
		auto_recycle = false,
		show_amount_in_title = false,
		always_show_products = true,
		enabled = false,
		ingredients = {
			{ type = "item", name = "iron-dust", amount = 50 },
			{ type = "item", name = "salt", amount = 1 },
		},
		energy_required = 32,
		results = {
			{ type = "fluid", name = "molten-iron", amount = 500 },
		},
		allow_productivity = true,
		hide_from_signal_gui = false,
		main_product = "molten-iron",
	},
	{
		type = "recipe",
		name = "molten-copper-from-dust-salt",
		icons = {
			{ icon = "__decomposer__/graphics/copper-dust.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/salt.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "metallurgy" },
		subgroup = "vulcanus-processes",
		order = "a[melting]-c[molten-copper-dust-salt]",
		crafting_machine_tint = {
			primary = { r = 0.575, g = 0.38, b = 0.292, a = 1.000 },
			secondary = { r = 0.594, g = 0.648, b = 0.658, a = 1.000 },
			tertiary = { r = 0.575, g = 0.38, b = 0.292, a = 1.000 },
			quaternary = { r = 0.594, g = 0.648, b = 0.658, a = 1.000 },
		},
		auto_recycle = false,
		show_amount_in_title = false,
		always_show_products = true,
		enabled = false,
		ingredients = {
			{ type = "item", name = "copper-dust", amount = 50 },
			{ type = "item", name = "salt", amount = 1 },
		},
		energy_required = 32,
		results = {
			{ type = "fluid", name = "molten-copper", amount = 500 },
		},
		allow_productivity = true,
		hide_from_signal_gui = false,
		main_product = "molten-copper",
	},
	{
		type = "recipe",
		name = "molten-iron-from-dust-calcite",
		icons = {
			{ icon = "__decomposer__/graphics/iron-dust.png", icon_size = 64 },
			{ icon = "__space-age__/graphics/icons/calcite.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "metallurgy" },
		subgroup = "vulcanus-processes",
		order = "a[melting]-b[molten-iron-dust-calcite]",
		crafting_machine_tint = {
			primary = { r = 0.38, g = 0.447, b = 0.49, a = 1.000 },
			secondary = { r = 0.498, g = 0.487, b = 0.49, a = 1.000 },
			tertiary = { r = 0.38, g = 0.447, b = 0.49, a = 1.000 },
			quaternary = { r = 0.498, g = 0.487, b = 0.49, a = 1.000 },
		},
		auto_recycle = false,
		show_amount_in_title = false,
		always_show_products = true,
		enabled = false,
		ingredients = {
			{ type = "item", name = "iron-dust", amount = 50 },
			{ type = "item", name = "calcite", amount = 1 },
		},
		energy_required = 32,
		results = {
			{ type = "fluid", name = "molten-iron", amount = 500 },
		},
		allow_productivity = true,
		hide_from_signal_gui = false,
		main_product = "molten-iron",
	},
	{
		type = "recipe",
		name = "molten-copper-from-dust-calcite",
		icons = {
			{ icon = "__decomposer__/graphics/copper-dust.png", icon_size = 64 },
			{ icon = "__space-age__/graphics/icons/calcite.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "metallurgy" },
		subgroup = "vulcanus-processes",
		order = "a[melting]-c[molten-copper-dust-calcite]",
		crafting_machine_tint = {
			primary = { r = 0.575, g = 0.38, b = 0.292, a = 1.000 },
			secondary = { r = 0.498, g = 0.487, b = 0.49, a = 1.000 },
			tertiary = { r = 0.575, g = 0.38, b = 0.292, a = 1.000 },
			quaternary = { r = 0.498, g = 0.487, b = 0.49, a = 1.000 },
		},
		auto_recycle = false,
		show_amount_in_title = false,
		always_show_products = true,
		enabled = false,
		ingredients = {
			{ type = "item", name = "copper-dust", amount = 50 },
			{ type = "item", name = "calcite", amount = 1 },
		},
		energy_required = 32,
		results = {
			{ type = "fluid", name = "molten-copper", amount = 500 },
		},
		allow_productivity = true,
		hide_from_signal_gui = false,
		main_product = "molten-copper",
	},
})
data:extend({
	{
		type = "recipe",
		name = "decomposer-sandfill",
		subgroup = "terrain",
		order = "c[sandfill]-a[sandfill]",
		energy_required = 0.5,
		enabled = false,
		auto_recycle = false,
		categories = { "organic" },
		allow_productivity = true,
		ingredients = {
			{ type = "item", name = "sand", amount = 45 },
		},
		results = { { type = "item", name = "decomposer-sandfill", amount = 1 } },
		crafting_machine_tint = {
			primary = { r = 0.634, g = 0.57, b = 0.418, a = 1.000 },
			secondary = { r = 0.761, g = 0.684, b = 0.502, a = 1.000 },
			tertiary = { r = 0.634, g = 0.57, b = 0.418, a = 1.000 },
			quaternary = { r = 0.761, g = 0.684, b = 0.502, a = 1.000 },
		},
	},
	{
		type = "recipe",
		name = "improvised-landfill",
		icon = "__decomposer__/graphics/improvised-landfill.png",
		subgroup = "terrain",
		order = "a[organic-products]-c[improvised-landfill]",
		energy_required = 0.5,
		enabled = false,
		auto_recycle = false,
		categories = { "organic" },
		allow_productivity = true,
		ingredients = {
			{ type = "item", name = "stone", amount = 20 },
			{ type = "item", name = "spoilage", amount = 60 },
		},
		results = { { type = "item", name = "landfill", amount = 1 } },
		crafting_machine_tint = {
			primary = { r = 0.376, g = 0.29, b = 0.211, a = 1.000 },
			secondary = { r = 0.451, g = 0.348, b = 0.253, a = 1.000 },
			tertiary = { r = 0.376, g = 0.29, b = 0.211, a = 1.000 },
			quaternary = { r = 0.451, g = 0.348, b = 0.253, a = 1.000 },
		},
	},
})
data:extend({
	{
		type = "recipe",
		name = "metallic-asteroid-methane-crushing",
		icons = {
			{ icon = "__space-age__/graphics/icons/metallic-asteroid-chunk.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/methane.png", icon_size = 64, scale = 0.4, shift = { 8, -8 } },
		},
		categories = { "organic", "chemistry", "decomposition" },
		subgroup = "space-crushing",
		order = "g-a-a",
		auto_recycle = false,
		enabled = false,
		ingredients = {
			{ type = "item", name = "metallic-asteroid-chunk", amount = 1 },
			{ type = "fluid", name = "methane", amount = 20 },
		},
		energy_required = 4,
		results = {
			{ type = "item", name = "iron-ore", amount = 40 },
		},
		crafting_machine_tint = {
			primary = { r = 0.417, g = 0.364, b = 0.396, a = 1.000 },
			secondary = { r = 0.5, g = 0.8, b = 0.1, a = 1.000 },
			tertiary = { r = 0.417, g = 0.364, b = 0.396, a = 1.000 },
			quaternary = { r = 0.5, g = 0.8, b = 0.1, a = 1.000 },
		},
		allow_productivity = true,
		allow_decomposition = false,
	},
	{
		type = "recipe",
		name = "carbonic-asteroid-gasification",
		icons = {
			{ icon = "__space-age__/graphics/icons/carbonic-asteroid-chunk.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/methane.png", icon_size = 64, scale = 0.4, shift = { 8, -8 } },
		},
		categories = { "decomposition" },
		subgroup = "space-crushing",
		order = "g-a-b",
		auto_recycle = false,
		enabled = false,
		ingredients = {
			{ type = "item", name = "carbonic-asteroid-chunk", amount = 1 },
			{ type = "fluid", name = "water", amount = 20 },
		},
		energy_required = 4,
		results = {
			{ type = "fluid", name = "methane", amount = 200 },
		},
		crafting_machine_tint = {
			primary = { r = 0.396, g = 0.376, b = 0.284, a = 1.000 },
			secondary = { r = 0.5, g = 0.8, b = 0.1, a = 1.000 },
			tertiary = { r = 0.396, g = 0.376, b = 0.284, a = 1.000 },
			quaternary = { r = 0.5, g = 0.8, b = 0.1, a = 1.000 },
		},
		allow_productivity = true,
		allow_decomposition = false,
	},
	{
		type = "recipe",
		name = "oxide-asteroid-melting",
		icons = {
			{ icon = "__space-age__/graphics/icons/oxide-asteroid-chunk.png", icon_size = 64 },
			{ icon = "__base__/graphics/icons/fluid/water.png", icon_size = 64, scale = 0.4, shift = { 8, -8 } },
		},
		categories = { "decomposition" },
		subgroup = "space-crushing",
		order = "g-a-c",
		auto_recycle = false,
		enabled = false,
		ingredients = {
			{ type = "item", name = "oxide-asteroid-chunk", amount = 1 },
			{ type = "item", name = "salt", amount = 1 },
		},
		energy_required = 4,
		results = {
			{ type = "fluid", name = "salt-water", amount = 200 },
		},
		crafting_machine_tint = {
			primary = { r = 0.484, g = 0.61, b = 0.622, a = 1.000 },
			secondary = { r = 0.171, g = 0.448, b = 0.528, a = 1.000 },
			tertiary = { r = 0.484, g = 0.61, b = 0.622, a = 1.000 },
			quaternary = { r = 0.171, g = 0.448, b = 0.528, a = 1.000 },
		},
		allow_productivity = true,
		allow_decomposition = false,
	},
	{
		type = "recipe",
		name = "ice-melting-decomposer",
		icons = {
			{ icon = "__space-age__/graphics/icons/ice.png", icon_size = 64 },
			{ icon = "__decomposer__/graphics/salt.png", icon_size = 64, scale = 0.3, shift = { 8, 8 } },
		},
		categories = { "decomposition" },
		subgroup = "decomposition-products",
		order = "d[fluids]-a[ice-melting]",
		auto_recycle = false,
		enabled = false,
		ingredients = {
			{ type = "item", name = "ice", amount = 1 },
			{ type = "item", name = "salt", amount = 1 },
		},
		energy_required = 1,
		results = {
			{ type = "fluid", name = "salt-water", amount = 25 },
		},
		crafting_machine_tint = {
			primary = { r = 0.433, g = 0.773, b = 1.000, a = 1.000 },
			secondary = { r = 0.591, g = 0.856, b = 1.000, a = 1.000 },
			tertiary = { r = 0.381, g = 0.428, b = 0.436, a = 0.502 },
			quaternary = { r = 0.499, g = 0.797, b = 0.793, a = 0.733 },
		},
		allow_productivity = true,
		allow_decomposition = false,
	},
})

data:extend({
	{
		type = "recipe",
		name = "degradation-module",
		subgroup = "module",
		order = "d[degradation]-a[degradation-module]",
		enabled = false,
		auto_recycle = false,
		categories = { "decomposition" },
		ingredients = {
			{ type = "item", name = "quality-module", amount = 1 },
			{ type = "item", name = "fermentation-bacteria", amount = 2 },
			{ type = "item", name = "lithic-bacteria", amount = 1 },
			{ type = "item", name = "salt", amount = 5 },
			{ type = "item", name = "spoilage", amount = 10 },
		},
		energy_required = 15,
		results = { { type = "item", name = "degradation-module", amount = 1 } },
		crafting_machine_tint = {
			primary = { r = 0.294, g = 0.25, b = 0.189, a = 1.000 },
			secondary = { r = 0.382, g = 0.325, b = 0.246, a = 1.000 },
			tertiary = { r = 0.294, g = 0.25, b = 0.189, a = 1.000 },
			quaternary = { r = 0.382, g = 0.325, b = 0.246, a = 1.000 },
		},
	},
	{
		type = "recipe",
		name = "degradation-module-2",
		subgroup = "module",
		order = "d[degradation]-b[degradation-module-2]",
		enabled = false,
		auto_recycle = false,
		categories = { "decomposition" },
		ingredients = {
			{ type = "item", name = "quality-module-2", amount = 1 },
			{ type = "item", name = "degradation-module", amount = 4 },
			{ type = "item", name = "fermentation-bacteria", amount = 6 },
			{ type = "item", name = "lithic-bacteria", amount = 3 },
			{ type = "item", name = "salt", amount = 10 },
			{ type = "item", name = "spoilage", amount = 20 },
		},
		energy_required = 30,
		results = { { type = "item", name = "degradation-module-2", amount = 1 } },
		crafting_machine_tint = {
			primary = { r = 0.326, g = 0.251, b = 0.196, a = 1.000 },
			secondary = { r = 0.424, g = 0.326, b = 0.255, a = 1.000 },
			tertiary = { r = 0.326, g = 0.251, b = 0.196, a = 1.000 },
			quaternary = { r = 0.424, g = 0.326, b = 0.255, a = 1.000 },
		},
	},
	{
		type = "recipe",
		name = "degradation-module-3",
		subgroup = "module",
		order = "d[degradation]-c[degradation-module-3]",
		enabled = false,
		auto_recycle = false,
		categories = { "decomposition" },
		ingredients = {
			{ type = "item", name = "quality-module-3", amount = 1 },
			{ type = "item", name = "degradation-module-2", amount = 4 },
			{ type = "item", name = "fermentation-bacteria", amount = 10 },
			{ type = "item", name = "lithic-bacteria", amount = 5 },
			{ type = "item", name = "salt", amount = 20 },
			{ type = "item", name = "spoilage", amount = 40 },
		},
		energy_required = 60,
		results = { { type = "item", name = "degradation-module-3", amount = 1 } },
		crafting_machine_tint = {
			primary = { r = 0.36, g = 0.254, b = 0.205, a = 1.000 },
			secondary = { r = 0.468, g = 0.33, b = 0.266, a = 1.000 },
			tertiary = { r = 0.36, g = 0.254, b = 0.205, a = 1.000 },
			quaternary = { r = 0.468, g = 0.33, b = 0.266, a = 1.000 },
		},
	},
})

data:extend({
	{
		type = "recipe",
		name = "corrosive-firearm-magazine",
		categories = { "decomposition" },
		energy_required = 5,
		ingredients = {
			{ type = "item", name = "firearm-magazine", amount = 5 },
			{ type = "item", name = "lithic-bacteria", amount = 1 },
		},
		results = { { type = "item", name = "corrosive-firearm-magazine", amount = 5 } },
		enabled = false,
		auto_recycle = false,
	},
	{
		type = "recipe",
		name = "poison-rocket",
		enabled = false,
		energy_required = 5,
		ingredients = {
			{ type = "item", name = "iron-plate", amount = 1 },
			{ type = "item", name = "poison-capsule", amount = 1 },
			{ type = "item", name = "fermented-fish", amount = 1 },
			{ type = "item", name = "explosives", amount = 1 },
		},
		results = { { type = "item", name = "poison-rocket", amount = 2 } },
	},
	{
		type = "recipe",
		name = "slowdown-rocket",
		enabled = false,
		energy_required = 5,
		ingredients = {
			{ type = "item", name = "iron-plate", amount = 1 },
			{ type = "item", name = "slowdown-capsule", amount = 1 },
			{ type = "item", name = "fermented-fish", amount = 1 },
			{ type = "item", name = "explosives", amount = 1 },
		},
		results = { { type = "item", name = "slowdown-rocket", amount = 2 } },
	},
})
