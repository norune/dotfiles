-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = MONITOR1,
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })

hl.monitor({
    output    = LAPTOP_MONITOR,
    mode      = "1920x1080@144.03",
    position  = "auto",
    scale     = 1,
})

hl.monitor({
    output    = HDMI_MONITOR,
    mode      = "2560x1440@144.01",
    position  = "auto-left",
    scale     = 1,
})

