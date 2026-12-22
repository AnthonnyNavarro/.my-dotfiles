return {
  "sphamba/smear-cursor.nvim",
  opts = {
    -- Check if the nerd font supports these
    legacy_computing_symbols_support = true,
    legacy_computing_symbols_support_vertical_bars = true,

    -- Stops the cmd from flickering but also the aniamtion when it is launched
    -- smear_to_cmd = false,

    -- Lessens the flickering in the cmd and search
    never_draw_over_target = true,

    -- Files where the smear is disabled
    -- filetypes_disabled = {},

    stiffness = 0.8,
    trailing_stiffness = 0.5,
    distance_stop_animating = 0.5,

    -- Insert mode animation opts
    --  TODO: Configure them to my liking

    -- stiffness_insert_mode = 0.5,
    -- trailing_stiffness_insert_mode = 0.5,
    -- damping_insert_mode = 0.9,
    -- trailing_exponent_insert_mode = 1.0,
    -- istance_stop_animating_vertical_bar = 0.875,
  },
}
