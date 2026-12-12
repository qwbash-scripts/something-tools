Utils = {}

function getPacketLoss()
    -- local pRakClient = sampGetRakclientInterface()
    -- local pRakClientStatistic = callMethod(sampGetRakclientFuncAddressByIndex(51), sampGetRakclientInterface(), 1, 0, pRakClient)
    -- local nStatValue1 = memory.getuint32(pRakClientStatistic + 0x94, true)
    -- local nStatValue2 = memory.getuint32(pRakClientStatistic + 0xB8, true)
    -- return nStatValue1 * 100.0 / nStatValue2
    return 0
end

function Utils.getCurrentChar()
    if info.recon.state then
        local result, ped = sampGetCharHandleBySampPlayerId(info.recon.player.id)
        if result then
            return ped
        end
    end
    return PLAYER_PED
end

function Utils.IAmAFuckingPerfectionist(number)
    return string.format("%02d", number)
end
