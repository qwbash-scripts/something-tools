imgui.OnFrame(function() return UI.clock_frame[0] and not isGamePaused() and isGameWindowForeground() and info.isESC == 0 end, function(player)
    player.HideCursor = true

    if (imgui.Begin('Clock', UI.clock_frame, imgui.WindowFlags.NoBackground + imgui.WindowFlags.NoDecoration + imgui.WindowFlags.AlwaysAutoResize)) then
        local style = {
            color = imgui.ImVec4(1.00, 1.00, 1.00, 1.00),
            colorHovered = imgui.ImVec4(0.72, 0.86, 1.00, 1.00),
            colorClicked = imgui.ImVec4(0.30, 0.66, 0.95, 1.00),
            outlineSize = 2,
            outlineColor = imgui.ImVec4(0.00, 0.00, 0.00, 0.90),
        }

        imgui.PushFont(UI.font[24])
        UI.Components.OutlineText(ti('clock'), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine(0)

        imgui.PushFont(UI.font[18])
        UI.Components.OutlineText(os.date('%Y-%m-%d %X'), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine(0, 30)

        imgui.PushFont(UI.font[24])
        UI.Components.OutlineText(ti('photo-dollar'), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine()

        imgui.PushFont(UI.font[18])
        UI.Components.OutlineText(tostring(info.fps), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine(0, 30)

        imgui.PushFont(UI.font[24])
        UI.Components.OutlineText(ti('wifi-off'), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine()

        imgui.PushFont(UI.font[18])
        UI.Components.OutlineText(string.format('%0.3f', getPacketLoss()), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.End()
    end
end)
