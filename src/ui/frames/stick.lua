imgui.OnFrame(function() return UI.stick_frame[0] and info.recon.state and info.recon.player.id ~= -1 and playerSticks[info.recon.player.id] and not isGamePaused() and isGameWindowForeground() end, function(player)
    player.HideCursor = true

    if (imgui.Begin('Stick', UI.stick_frame, imgui.WindowFlags.NoDecoration + imgui.WindowFlags.NoBackground)) then
        local DL = imgui.GetBackgroundDrawList()
        local wp = imgui.GetWindowPos()
        imgui.SetCursorScreenPos(imgui.ImVec2(wp.x + 136, wp.y + 136))
        local p = imgui.GetCursorScreenPos()

        DL:AddRect(imgui.ImVec2(p.x - 128, p.y - 128), imgui.ImVec2(p.x + 128, p.y + 128), 0xFF1c1c1c, 0, 0, 2.5)

        local cx, cy = wp.x + 136, wp.y + 136

        local stick = playerSticks[info.recon.player.id]
        if not stick then
            return
        end

        local sx = stick.x > 32767 and stick.x - 65536 or stick.x
        local sy = stick.y > 32767 and stick.y - 65536 or stick.y

        local px = cx + (sx / 128.0) * 128
        local py = cy + (sy / 128.0) * 128

        local color = stick.cheat and 0xFF0000FF or 0xFF008CFF

        DL:AddCircleFilled(imgui.ImVec2(px, py), 5, color)
        DL:AddCircle(imgui.ImVec2(px, py), 6.5, 0xFF000000)
    end
    imgui.End()
end)
