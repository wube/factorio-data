local procession_style = require("__base__/prototypes/planet/procession-style")
local procession_graphic_catalogue = require("__base__/prototypes/planet/procession-graphic-catalogue-types")

local space_layers = {}
space_layers.departure =
{
  {
    type = "cover-graphic",
    name = "space paralax stars",
    render_layer = "floor",
    secondary_draw_order = -20,
    reference_group = "procession-stars-bg",
    texture_relative_to = "ground-origin",
    distance_traveled_strength = { 0.0, 0.0 },
    pod_movement_strength = { 0.8, 0.8 },
    world_size = { 1024, 1024 },
    graphic = { type = "location-catalogue", catalogue_id = procession_graphic_catalogue.planet_stars_background },
    frames =
    {
      { timestamp = 175 , opacity = 0.00 },
      { timestamp = 350 , opacity = 1.00 },
    }
  }
}

local intermezzo_rate = 0.4
space_layers.intermezzo =
{
  {
    type = "cover-graphic",
    name = "space paralax stars",
    render_layer = "floor",
    secondary_draw_order = -20,
    reference_group = "procession-stars-bg",
    inherit_from = "procession-stars-bg",
    texture_relative_to = "ground-origin",
    distance_traveled_strength = { 0.0, 0.0 },
    pod_movement_strength = { 0.8, 0.8 },
    world_size = { 1024, 1024 },
    graphic = { type = "location-catalogue", catalogue_id = procession_graphic_catalogue.planet_stars_background },
    frames =
    {
      { timestamp = 0 , offset = { 0.0, 0.0 } },
      { timestamp = 50, offset = { -1.25 * intermezzo_rate, 0.0 } }
    }
  }
}

space_layers.arrival =
{
  {
    type = "cover-graphic",
    name = "space paralax stars",
    render_layer = "floor",
    secondary_draw_order = -20,
    texture_relative_to = "spawn-origin",
    distance_traveled_strength = { 0.0, 0.0 },
    pod_movement_strength = { 0.8, 0.8 },
    inherit_from = "procession-stars-bg",
    world_size = { 1024, 1024 },
    graphic = { type = "location-catalogue", catalogue_id = procession_graphic_catalogue.planet_stars_background },
    frames =
    {
      { timestamp = 50, opacity = 1.00 },
      { timestamp = 150, opacity = 0.00 },
    }
  }
}
return space_layers
