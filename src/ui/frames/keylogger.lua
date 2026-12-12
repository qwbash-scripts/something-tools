local keysOrder = {
    onFoot = {
        'W', 'A', 'S', 'D', 'Alt', 'Sprint', 'Jump', 'C', 'F', 'LBM', 'RBM'
    },
    inCar = {
        'W', 'A', 'S', 'D', 'Alt', 'Jump', 'Ctrl',
        'F', 'LBM', 'RBM', 'H', 'Q', 'E', 'Up', 'Down'
    },
    pass = {
        'Ctrl', 'Alt', 'Jump', 'Q', 'E', 'H'
    }
}

imgui.OnFrame(function() return UI.keylogger_frame[0] and info.recon.state and info.recon.player.id ~= -1 and not isGamePaused() and isGameWindowForeground() and info.isESC == 0 end, function(player)
    player.HideCursor = true

    if (imgui.Begin('Keylogger', UI.keylogger_frame, imgui.WindowFlags.NoDecoration + imgui.WindowFlags.NoBackground + imgui.WindowFlags.AlwaysAutoResize)) then
        local style = {
            color = imgui.ImVec4(1, 1, 1, 1),
            holdColor = imgui.ImVec4(0.9608, 0.5294, 0.1255, 1),
            outlineSize = 2,
            outlineColor = imgui.ImVec4(0, 0, 0, 0.9)
        }

        imgui.PushFont(UI.font[18])
        for _, name in pairs(keysOrder[info.recon.syncType]) do
            local keyInfo = info.recon.keys[name]
            local text = keyInfo.state and (string.format('%s [%s] (hold)', name, keyInfo.count)) or (string.format('%s [%s]', name, keyInfo.count))
            local color = keyInfo.state and style.holdColor or style.color
            UI.Components.OutlineText(text, color, style.outlineSize, style.outlineColor)
        end
        imgui.PopFont()
    end
    imgui.End()
end)
