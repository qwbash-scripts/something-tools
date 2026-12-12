playerSticks = {}

function sampev.onPlayerSync(playerId, data)
    local lr = data.leftRightKeys
    local ud = data.upDownKeys

    local isOutOfRange = false

    local signedLr = lr == nil and 0 or lr > 128 and lr - 65535 or lr
    local signedUd = ud == nil and 0 or ud > 128 and ud - 65535 or ud

    if signedLr < -128 or signedLr > 128 then isOutOfRange = true end
    if signedUd < -128 or signedUd > 128 then isOutOfRange = true end

    playerSticks[playerId] = { x = signedLr, y = signedUd, cheat = isOutOfRange }

    if info.recon.player.id == playerId then
        info.recon.player.animId = data.animationId

        if info.recon.syncType ~= 'onFoot' then
            info.recon.syncType = 'onFoot'
            info.recon.pressed_keys = {}
            info.recon.clearKeys()
        end

        for key, dataa in pairs(info.recon.keys) do
            local pressed_key = dataa.check[info.recon.syncType](data)

            if pressed_key ~= nil and pressed_key ~= dataa.state then
                dataa.state = pressed_key

                if pressed_key then
                    dataa.count = dataa.count + 1
                    local new_entry = { key = key, state = true }
                    dataa.entry = new_entry
                    table.insert(info.recon.pressed_keys, new_entry)
                else
                    if dataa.entry then
                        dataa.entry.state = false
                        dataa.entry = nil
                    end
                end
            end
        end
    end
end

function sampev.onVehicleSync(playerId, vehicleId, data)
    local lr = data.leftRightKeys
    local ud = data.upDownKeys

    local isOutOfRange = false

    local signedLr = lr == nil and 0 or lr > 128 and lr - 65535 or lr
    local signedUd = ud == nil and 0 or ud > 128 and ud - 65535 or ud

    if signedLr < -128 or signedLr > 128 then isOutOfRange = true end
    if signedUd < -128 or signedUd > 128 then isOutOfRange = true end

    playerSticks[playerId] = { x = signedLr, y = signedUd, cheat = isOutOfRange }

    if vehicleId == info.recon.veh.id then
        info.recon.player.id = playerId
        if info.recon.syncType ~= 'inCar' then
            info.recon.syncType = 'inCar'
            info.recon.pressed_keys = {}
            info.recon.clearKeys()
        end
        for key, dataa in pairs(info.recon.keys) do
            local pressed_key = dataa.check[info.recon.syncType](data)

            if pressed_key ~= nil and pressed_key ~= dataa.state then
                dataa.state = pressed_key

                if pressed_key then
                    dataa.count = dataa.count + 1
                    local new_entry = { key = key, state = true }
                    dataa.entry = new_entry
                    table.insert(info.recon.pressed_keys, new_entry)
                else
                    if dataa.entry then
                        dataa.entry.state = false
                        dataa.entry = nil
                    end
                end
            end
        end
    end
end

function sampev.onPassengerSync(playerId, data)
    if playerId == info.recon.player.id then
        if info.recon.syncType ~= 'pass' then
            info.recon.syncType = 'pass'
            info.recon.pressed_keys = {}
            info.recon.clearKeys()
        end
        for key, dataa in pairs(info.recon.keys) do
            local pressed_key = dataa.check[info.recon.syncType](data)

            if pressed_key ~= nil and pressed_key ~= dataa.state then
                dataa.state = pressed_key

                if pressed_key then
                    dataa.count = dataa.count + 1
                    local new_entry = { key = key, state = true }
                    dataa.entry = new_entry
                    table.insert(info.recon.pressed_keys, new_entry)
                else
                    if dataa.entry then
                        dataa.entry.state = false
                        dataa.entry = nil
                    end
                end
            end
        end
    end
end

function sampev.onPlayerQuit(playerId, reason)
    if playerSticks[playerId] ~= nil then
        playerSticks[playerId] = nil
    end
end

function sampev.onTogglePlayerSpectating(state)
    info.recon.state = state
    if not state then
        info.recon.player.id = -1
        info.recon.player.animId = -1
        info.recon.veh.id = -1
        info.recon.clearKeys()
    end
end

function sampev.onSpectatePlayer(playerId, camType)
    info.recon.player.id = playerId
end

function sampev.onSpectateVehicle(vehicleId, camType)
    info.recon.veh.id = vehicleId
end

local reconTextDrawID2Pos = {}
function sampev.onShowTextDraw(id, textdraw)
    local textdrawPos = string.format('%0.1f:%0.1f', textdraw.position.x, textdraw.position.y)

    if textdrawPos == '585.2:186.1' then
        local playerId = textdraw.text:match('(%d+)'):match('(%d+)')
        info.recon.player.id = tonumber(playerId)
    end
    reconTextDrawID2Pos[id] = textdrawPos
end

function sampev.onTextDrawSetString(id, text)
    if info.recon.state and reconTextDrawID2Pos[id] == '585.2:186.1' and text:find('(%d+)') then
        local playerId = text:match('(%d+)'):match('(%d+)')
        info.recon.player.id = tonumber(playerId)
    end
end
