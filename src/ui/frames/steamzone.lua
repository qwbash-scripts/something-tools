local orgColor = {
    [2147502591] = 'Полицай',
    [2147503871] = 'СФПД',
    [0368966908] = 'Без орги',
    [2164227710] = 'Болька',
    [2160918272] = 'Мэрия',
    [2164221491] = 'Автошкола',
    [2164212992] = 'Пожарка',
    [2159918525] = 'ТСР',
    [2157536819] = 'Армия',
    [2164228096] = 'СМИ',
    [2566951719] = 'Грув',
    [2580667164] = 'Вагос',
    [2580283596] = 'Баллас',
    [2566979554] = 'Ацтек',
    [2573625087] = 'Рифа',
    [2158524536] = 'Ночной волк',
    [4285962201] = 'Русская мафия',
    [2157314562] = 'Якудза',
    [2157523814] = 'ЛКН',
    [2159694877] = 'Варлок',
    [2161094470] = 'Байкер',
    [4278734699] = 'СТК',
    [0023486046] = 'В маске',
    [0016777215] = 'Неизвестно'
}

imgui.OnFrame(function() return UI.szone_frame[0] and not (info.recon.state and Config.streamzone.hideInRecon[0]) and info.isESC == 0 end, function(player)
    player.HideCursor = true

    if (imgui.Begin('Streamzone', UI.szone_frame, imgui.WindowFlags.NoDecoration + imgui.WindowFlags.NoBackground + imgui.WindowFlags.AlwaysAutoResize)) then
        local players = {}

        for _, v in pairs(getAllChars()) do
            local res, id = sampGetPlayerIdByCharHandle(v)

            if res and v ~= PLAYER_PED then
                local px, py, pz = getCharCoordinates(PLAYER_PED)
                local vx, vy, vz = getCharCoordinates(v)
                local dist = getDistanceBetweenCoords3d(vx, vy, vz + 0.5, px, py, pz + 0.5)
                table.insert(players, {
                    id = id,
                    nick = sampGetPlayerNickname(id),
                    onfoot = isCharOnFoot(v),
                    lvl = sampGetPlayerScore(id),
                    speed = getCharSpeed(v),
                    distance = dist,
                    org = orgColor[sampGetPlayerColor(id)] or 'Неизвестно'
                })
            end
        end

        table.sort(players, function(a, b)
            if Config.streamzone.sort[0] == 0 then
                return a.lvl > b.lvl
            elseif Config.streamzone.sort[0] == 1 then
                return a.lvl < b.lvl
            end
        end)

        local style = {
            color = imgui.ImVec4(1, 1, 1, 1),
            outlineSize = 2,
            outlineColor = imgui.ImVec4(0, 0, 0, 0.9)
        }

        imgui.PushFont(UI.font[17])
        local header = string.format("streamzone (players: %d)", #players)
        local lines = {}
        for i = #players - Config.streamzone.lines[0] + 1, #players do
            local pl = players[i]
            if pl ~= nil then
                local text = u8(string.format('%s[%s] [LVL: %s]%s%s%s',
                    pl.nick, pl.id, pl.lvl,
                    Config.streamzone.org[0] and (' [' .. pl.org .. ']') or '',
                    Config.streamzone.speed[0] and string.format(' - %0.1f km/h', pl.speed) or '',
                    Config.streamzone.dist[0] and string.format(' - %0.1f m', pl.distance) or ''
                ))
                lines[#lines + 1] = { text, pl.lvl < 10 and Config.streamzone.warnTextColor or Config.streamzone.normalTextColor }
            end
        end

        UI.Components.OutlineTextAlign(header, style.color, style.outlineSize, style.outlineColor, 'right')
        for _, l in ipairs(lines) do
            UI.Components.OutlineTextAlign(l[1], l[2], style.outlineSize, style.outlineColor, 'right')
        end
        imgui.PopFont()
    end
    imgui.End()
end)
