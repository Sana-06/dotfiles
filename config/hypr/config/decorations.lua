-- Look and feel configuration

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 12,
        border_size = 1,
        extend_border_grab_area = 10,
        resize_on_border = true,
        col = {
            active_border = {
                colors = { CACHYLGREEN, CACHYDGREEN },
                angle = 45,
            },
            inactive_border = CACHYGRAY,
        },
    },
    group = {
        col = {
            border_active = CACHYLBLUE,
            border_inactive = CACHYGRAY,
            border_locked_active = CACHYDBLUE,
            border_locked_inactive = CACHYGRAY,
        },
        groupbar = {
            col = {
                active = CACHYLGREEN,
                inactive = CACHYGRAY,
                locked_active = CACHYDBLUE,
                locked_inactive = CACHYGRAY,
            },
        },
    },
    decoration = {
    dim_special = 0.3,

    -- Rounded corners
    rounding = 16,

    -- Transparency
    active_opacity = 0.92,
    inactive_opacity = 0.86,
    fullscreen_opacity = 1.0,

    -- Frosted glass
    blur = {
        enabled = true,
        size = 8,
        passes = 2,
        special = true,
        new_optimizations = true,
    },

    -- Soft shadows
    shadow = {
        enabled = true,
        range = 24,
        render_power = 3,
        color = 0x55000000,
        color_inactive = 0x30000000,
    },
},
})
