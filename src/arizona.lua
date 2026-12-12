Arizona = {}

hVorbisFile = ffi.load('vorbisFile')
hAZVoice = ffi.load('azrtc.asi')

ffi.cdef [[
    int is_in_green_zone();
    size_t _Z22get_current_zone_name2PDuj(char *buffer, size_t bufferSize);
    char micStatus();
]]

tp_menu = {
    pos_edit = false,
    targets = {
        places = {
            title = ti('map') .. u8(' Места:'),
            list = Config.places_list
        },
        cars = {
            title = ti('car') .. u8(' Автомобили:'),
            list = {}
        }
    }
}

function Arizona:Init()
    addEventHandler('onReceivePacket', function(id, bs)
        if id == 220 then
            raknetBitStreamReadInt8(bs);
            local ptype = raknetBitStreamReadInt8(bs)
            if ptype == 17 then
                raknetBitStreamReadInt32(bs)
                local length = raknetBitStreamReadInt16(bs)
                local encoded = raknetBitStreamReadInt8(bs)
                if length > 0 then
                    local text = (encoded ~= 0) and raknetBitStreamDecodeString(bs, length + encoded) or
                      raknetBitStreamReadString(bs, length)
                    local event, data = text:match("^window.executeEvent%('(.-)', .(.+).%);$");
                    local json = decodeJson(data)

                    if event == 'event.vehicleMenu.pushVehicleItem' then
                        if json[1].status == 'loaded' then
                            local carId = -1
                            for _, label in pairs(json[1].labels) do
                                if label.icon == 'icon-id' then
                                    carId = label.title
                                end
                            end

                            tp_menu.targets.cars.list[json[1].title] = { id = json[1].id, status = json[1].status, sysName = json[1].sysName, carId = carId }
                        end

                        if json[1].status == 'notLoaded' then
                            for k, v in pairs(tp_menu.targets.cars.list) do
                                if json[1].id == v.id then
                                    tp_menu.targets.cars.list[json[1].title] = nil
                                end
                            end
                        end
                    end
                end
            end

            if ptype == 183 then
                local world = raknetBitStreamReadInt32(bs)
                if world < 0 then world = world + 0x100000000 end
                info.vw = world
            end
        end
    end)

    addEventHandler('onSendPacket', function(id, bs)
        if id == 220 then
            id = raknetBitStreamReadInt8(bs)
            local packettype = raknetBitStreamReadInt8(bs)
            if packettype == 18 then
                local strlen = raknetBitStreamReadInt16(bs)
                local str = raknetBitStreamReadString(bs, strlen)
                if str:find('onSvelteAppVersion') then
                    CEF:evalanon(JS.HideMic)
                end

                if str:find("mainMenu.status") then
                    local status = str:match("mainMenu.status|(%d)")
                    info.isESC = tonumber(status)
                end
            end
        end
    end)
end

function Arizona:MicStatus()
    return hAZVoice.micStatus()
end

function Arizona:IsInGreenZone()
    return bit.band(hVorbisFile.is_in_green_zone(), 1) ~= 0
end

function Arizona:GetCurrentZoneName()
    local len = hVorbisFile._Z22get_current_zone_name2PDuj(nil, 0)
    if len == 0 then
        return 'Неизвестно'
    end

    local buffer = ffi.new('char[?]', len + 1)

    local written = hVorbisFile._Z22get_current_zone_name2PDuj(buffer, len + 1)

    local zone_name
    if written > 0 and written <= len then
        zone_name = ffi.string(buffer, written)
        return u8:decode(zone_name)
    else
        zone_name = ffi.string(buffer, len)
        return u8:decode(zone_name)
    end
end
