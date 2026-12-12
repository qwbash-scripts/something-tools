imgui.OnFrame(function() return UI.settings_frame[0] and not isGamePaused() and isGameWindowForeground() end, function(player)
    local sh, sw = getScreenResolution()
    imgui.SetNextWindowPos(imgui.ImVec2(sh / 2, sw / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
    imgui.SetNextWindowSize(imgui.ImVec2(300, 300), imgui.Cond.FirstUseEver)
    if imgui.Begin('Settings', UI.settings_frame, imgui.WindowFlags.NoCollapse + imgui.WindowFlags.NoResize + imgui.WindowFlags.NoSavedSettings) then
        if imgui.Checkbox(u8('clock_frame'), UI.clock_frame) then Config() end
        if imgui.Checkbox(u8('info_frame'), UI.info_frame) then Config() end
        if imgui.Checkbox(u8('tpmenu_frame'), UI.tpmenu_frame) then Config() end
        if imgui.Checkbox(u8('stick_frame (bot detect)'), UI.stick_frame) then Config() end
        if imgui.Checkbox(u8('streamzone_frame'), UI.szone_frame) then Config() end

        imgui.Separator()

        imgui.Text("TODO: edit tp_menu items")
        imgui.Text("TODO: settings for streamzone frame")
        imgui.Text("TODO: SAMP Client support")
        imgui.Text("TODO: /crd /nick /tpr")
        imgui.Text("TODO: /botcheck render")

        imgui.End()
    end
end)
