-- Workspace rules wiki https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
hl.workspace_rule({ workspace = "name:gaming", monitor = MONITOR1 })

local monitors = { MONITOR1, MONITOR2 }
local workspacesPerMonitor = 5

for m, monitor in ipairs(monitors) do
    for i = 1, workspacesPerMonitor do
        hl.workspace_rule({
            workspace  = tostring((m - 1) * workspacesPerMonitor + i),
            monitor    = monitor,
            default    = i == 1,
            persistent = true,
        })
    end
end

-- For other layouts such as scrolling, see example below
-- hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true, layout = "scrolling" })
