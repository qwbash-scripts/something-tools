imgui.OnFrame(function() return UI.tpmenu_frame[0] and not info.recon.state and info.isESC == 0 end, function(player)
    player.HideCursor = true
    local res = imgui.GetIO().DisplaySize

    imgui.SetNextWindowPos(imgui.ImVec2(res.x / 2, res.y / 2), imgui.Cond.FirstUseEver, imgui.ImVec2(0.5, 0.5))
    if imgui.Begin('tp_menu', UI.tpmenu_frame, imgui.WindowFlags.NoBackground + imgui.WindowFlags.NoDecoration + imgui.WindowFlags.AlwaysAutoResize) then
        local style = {
            color = imgui.ImVec4(1.00, 1.00, 1.00, 1.00),
            colorHovered = imgui.ImVec4(0.72, 0.86, 1.00, 1.00),
            colorClicked = imgui.ImVec4(0.30, 0.66, 0.95, 1.00),
            outlineSize = 2,
            outlineColor = imgui.ImVec4(0.00, 0.00, 0.00, 0.90),
            sectionGap = 12,
            marginLeft = 7
        }

        imgui.PushFont(UI.font[18])
        for action, data in pairs(tp_menu.targets) do
            if action == 'places' then
                UI.Components.OutlineText(data.title, style.color, style.outlineSize, style.outlineColor)
                for name, cmd in pairs(data.list) do
                    imgui.SetCursorPosX(imgui.GetCursorPosX() + style.marginLeft)
                    if UI.Components.ClickableText(u8(name), style.color, style.colorHovered, style.colorClicked, style.outlineSize, style.outlineColor, false) then
                        sampSendChat(string.format('%s', cmd))
                    end
                end
            elseif action == 'cars' then
                UI.Components.OutlineText(data.title, style.color, style.outlineSize, style.outlineColor)
                for carName, carInfo in pairs(data.list) do
                    imgui.SetCursorPosX(imgui.GetCursorPosX() + style.marginLeft)
                    local clicked, alt = UI.Components.ClickableText(u8(carName), style.color, style.colorHovered, style.colorClicked, style.outlineSize, style.outlineColor, true, imgui.GetIO().KeyAlt)
                    if clicked then
                        if alt then
                            sampSendChat(string.format('/getherecar %s', carInfo.carId))
                        else
                            sampSendChat(string.format('/gotocar %s', carInfo.carId))
                        end
                    end
                end
            end
            imgui.SetCursorPosY(imgui.GetCursorPosY() + style.sectionGap)
        end
        imgui.PopFont()
    end
end)
