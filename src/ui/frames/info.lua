return imgui.OnFrame(function() return UI.info_frame[0] and not isGamePaused() and not isPauseMenuActive() and isGameWindowForeground() and info.isESC == 0 end, function(player)
    player.HideCursor = true

    if (imgui.Begin('info', UI.info_frame, imgui.WindowFlags.NoBackground + imgui.WindowFlags.NoDecoration + imgui.WindowFlags.AlwaysAutoResize)) then
        local style = {
            color = imgui.ImVec4(1.00, 1.00, 1.00, 1.00),
            colorHovered = imgui.ImVec4(0.72, 0.86, 1.00, 1.00),
            colorClicked = imgui.ImVec4(0.30, 0.66, 0.95, 1.00),
            outlineSize = 2,
            outlineColor = imgui.ImVec4(0.00, 0.00, 0.00, 0.90),
        }
        imgui.PushFont(UI.font[24])
        UI.Components.OutlineText(ti('world-longitude'), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine(0)

        imgui.PushFont(UI.font[18])
        local px, py, pz = getCharCoordinates(Utils.getCurrentChar())
        UI.Components.OutlineText(string.format('%0.3f %0.3f %0.3f', px, py, pz), style.color, style.outlineSize, style.outlineColor)
        imgui.SameLine()
        UI.Components.OutlineText(string.format('[int: %s | vw: %s]', getCharActiveInterior(Utils.getCurrentChar()), info.vw), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine()

        imgui.PushFont(UI.font[24])
        UI.Components.OutlineText(ti('dashboard'), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine()

        imgui.PushFont(UI.font[18])
        local speed = 0
        if isCharInAnyCar(Utils.getCurrentChar()) then
            speed = getCharSpeed(Utils.getCurrentChar()) * 3.6
        else
            speed = getCharSpeed(Utils.getCurrentChar())
        end
        UI.Components.OutlineText(string.format('%d km/h', speed), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        if info.recon.state then
            imgui.SameLine()

            imgui.PushFont(UI.font[24])
            UI.Components.OutlineText(ti('walk'), style.color, style.outlineSize, style.outlineColor)
            imgui.PopFont()

            imgui.SameLine()

            imgui.PushFont(UI.font[18])
            UI.Components.OutlineText(tostring(info.recon.player.animId), style.color, style.outlineSize, style.outlineColor)
            imgui.PopFont()
        end
        -- imgui.SameLine()

        imgui.PushFont(UI.font[24])
        UI.Components.OutlineText(ti('map-pin-search'), Arizona:IsInGreenZone() and imgui.ImVec4(0.0, 1.0, 0.0, 1.0) or imgui.ImVec4(1.0, 0.0, 0.0, 1.0), style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine()

        imgui.PushFont(UI.font[18])
        UI.Components.OutlineText(u8(Arizona:GetCurrentZoneName()), style.color, style.outlineSize, style.outlineColor)
        imgui.PopFont()

        imgui.SameLine()
        imgui.PushFont(UI.font[24])
        local micStatus = Arizona:MicStatus()
        if micStatus == 0 then
            UI.Components.OutlineText(ti('microphone-off'), style.color, style.outlineSize, style.outlineColor)
        elseif micStatus == 1 then
            UI.Components.OutlineText(ti('microphone'), imgui.ImVec4(0.2392, 0.8588, 0.3451, 1.0), style.outlineSize, style.outlineColor)
        elseif micStatus == 2 then
            UI.Components.OutlineText(ti('microphone-off'), imgui.ImVec4(1.0, 0.0, 0.0, 1.0), style.outlineSize, style.outlineColor)
        end
        imgui.PopFont()
        imgui.SameLine()
        -- imgui.PushFont(UI.font[18])
        -- UI.Components.OutlineText(string.format("(%s%%)"), style.color, style.outlineSize, style.outlineColor)
        -- imgui.PopFont()
        -- imgui.PushFont(fonts[24])
        -- imgui.OutlineText(ti("sword"), style.color, style.outlineSize, style.outlineColor)
        -- imgui.PopFont()

        -- imgui.SameLine()

        -- imgui.PushFont(fonts[18])
        -- if not isCurrentWeaponMelee() then
        --     local totalAmmo = getAmmoInCharWeapon(PLAYER_PED, playerInfo.weaponId) - playerInfo.ammoInClip
        --     imgui.OutlineText(string.format("%s [%s/%s]", playerInfo.weaponName, playerInfo.ammoInClip, totalAmmo), style.color, style.outlineSize, style.outlineColor)
        -- else
        --     imgui.OutlineText(string.format("%s", playerInfo.weaponName), style.color, style.outlineSize, style.outlineColor)
        -- end
        -- imgui.PopFont()
        imgui.End()
    end
end)
