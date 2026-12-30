local wm = omniwm

wm.keymap.set("Option+Shift+R", function(ctx)
    local workspace = ctx.workspace
    if not workspace then return end

    wm.launch({
        "osascript",
        "-e",
        'text returned of (display dialog "Workspace name" default answer "")',
    }, function(result)
        if result.status ~= "exited" or result.code ~= 0 then return end

        local name = result.stdout:gsub("%s+$", "")
        if name ~= "" then
            wm.dispatch("workspace", "rename", workspace, name)
        end
    end)
end, { label = "Rename workspace" })
