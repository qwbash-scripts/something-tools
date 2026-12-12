ffi = require('ffi')
memory = require('memory')

cjc = require('carbJsonConfig')
sampev = require('samp.events')

encoding = require('encoding')
encoding.default = 'CP1251'
u8 = encoding.UTF8

imgui = require('mimgui')
ti = require('tabler_icons')

BASE_PATH = getGameDirectory() .. '\\moonloader'

info = {
    fps = -1,
    vw = -1,
    isESC = 0,
    recon = {
        state = false,
        syncType = 'onFoot',
        player = {
            id = -1,
            animId = -1,
        },
        veh = {
            inc = false,
            id = -1
        },
        pressed_keys = {},
        keys = {
            W = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_203_0)
                        return arg_203_0.upDownKeys == 65408
                    end,
                    inCar = function(arg_204_0)
                        return bit.band(arg_204_0.keysData, 8) == 8
                    end,
                    pass = function(arg_205_0)
                        return bit.band(arg_205_0.keysData, 8) == 8
                    end
                }
            },
            A = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_206_0)
                        return arg_206_0.leftRightKeys == 65408
                    end,
                    inCar = function(arg_207_0)
                        return arg_207_0.leftRightKeys == 65408
                    end,
                    pass = function(arg_208_0)
                        return arg_208_0.leftRightKeys == 65408
                    end
                }
            },
            S = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_209_0)
                        return arg_209_0.upDownKeys == 128
                    end,
                    inCar = function(arg_210_0)
                        return bit.band(arg_210_0.keysData, 32) == 32
                    end,
                    pass = function(arg_211_0)
                        return bit.band(arg_211_0.keysData, 32) == 32
                    end
                }
            },
            D = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_212_0)
                        return arg_212_0.leftRightKeys == 128
                    end,
                    inCar = function(arg_213_0)
                        return arg_213_0.leftRightKeys == 128
                    end,
                    pass = function(arg_214_0)
                        return arg_214_0.leftRightKeys == 128
                    end
                }
            },
            Alt = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_215_0)
                        return bit.band(arg_215_0.keysData, 1024) == 1024
                    end,
                    inCar = function(arg_216_0)
                        return bit.band(arg_216_0.keysData, 4) == 4
                    end,
                    pass = function(arg_217_0)
                        return bit.band(arg_217_0.keysData, 4) == 4
                    end
                }
            },
            Sprint = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_218_0)
                        return bit.band(arg_218_0.keysData, 8) == 8
                    end,
                    inCar = function(arg_219_0)
                        return nil
                    end,
                    pass = function(arg_220_0)
                        return nil
                    end
                }
            },
            Jump = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_221_0)
                        return bit.band(arg_221_0.keysData, 32) == 32
                    end,
                    inCar = function(arg_222_0)
                        return bit.band(arg_222_0.keysData, 128) == 128
                    end,
                    pass = function(arg_223_0)
                        return bit.band(arg_223_0.keysData, 128) == 128
                    end
                }
            },
            Ctrl = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_224_0)
                        return nil
                    end,
                    inCar = function(arg_225_0)
                        return bit.band(arg_225_0.keysData, 1) == 1
                    end,
                    pass = function(arg_226_0)
                        return bit.band(arg_226_0.keysData, 1) == 1
                    end
                }
            },
            F = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_227_0)
                        return bit.band(arg_227_0.keysData, 16) == 16
                    end,
                    inCar = function(arg_228_0)
                        return bit.band(arg_228_0.keysData, 16) == 16
                    end,
                    pass = function(arg_229_0)
                        return nil
                    end
                }
            },
            C = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_230_0)
                        return bit.band(arg_230_0.keysData, 2) == 2
                    end,
                    inCar = function(arg_231_0)
                        return nil
                    end,
                    pass = function(arg_232_0)
                        return nil
                    end
                }
            },
            LBM = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_233_0)
                        return bit.band(arg_233_0.keysData, 4) == 4
                    end,
                    inCar = function(arg_234_0)
                        return nil
                    end,
                    pass = function(arg_235_0)
                        return nil
                    end
                }
            },
            RBM = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_236_0)
                        return bit.band(arg_236_0.keysData, 128) == 128
                    end,
                    inCar = function(arg_237_0)
                        return nil
                    end,
                    pass = function(arg_238_0)
                        return nil
                    end
                }
            },
            H = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_239_0)
                        return arg_239_0.specialKey == 3
                    end,
                    inCar = function(arg_240_0)
                        return bit.band(arg_240_0.keysData, 2) == 2
                    end,
                    pass = function(arg_241_0)
                        return bit.band(arg_241_0.keysData, 2) == 2
                    end
                }
            },
            Q = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_242_0)
                        return nil
                    end,
                    inCar = function(arg_243_0)
                        return bit.band(arg_243_0.keysData, 256) == 256
                    end,
                    pass = function(arg_244_0)
                        return bit.band(arg_244_0.keysData, 256) == 256
                    end
                }
            },
            E = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_245_0)
                        return nil
                    end,
                    inCar = function(arg_246_0)
                        return bit.band(arg_246_0.keysData, 64) == 64
                    end,
                    pass = function(arg_247_0)
                        return bit.band(arg_247_0.keysData, 64) == 64
                    end
                }
            },
            Up = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_248_0)
                        return nil
                    end,
                    inCar = function(arg_249_0)
                        return arg_249_0.upDownKeys == 65408
                    end,
                    pass = function(arg_250_0)
                        return nil
                    end
                }
            },
            Down = {
                timer = 0,
                count = 0,
                state = false,
                check = {
                    onFoot = function(arg_251_0)
                        return nil
                    end,
                    inCar = function(arg_252_0)
                        return arg_252_0.upDownKeys == 128
                    end,
                    pass = function(arg_253_0)
                        return nil
                    end
                }
            }
        },
        clearKeys = function()
            for _, k_data in pairs(info.recon.keys) do
                k_data.state = false
                k_data.count = 0
                k_data.entry = nil
            end
        end

    }
}

require('config')
require('cef')
require('js')
require('utils')
require('arizona')
require('ui')
require('events')

local font = renderCreateFont("Iosevka NF", 11, 5)

function main()
    while not isSampAvailable() do wait(0) end
    Arizona:Init()
    CEF:evalanon(JS.HideMic)

    lua_thread.create(function()
        while true do
            wait(500)
            info.fps = ('%.0f'):format(memory.getfloat(0xB7CB50, true))
        end
    end)

    sampRegisterChatCommand('tes', function(arg)
        hVorbisFile.ScaleBlipIcons(tonumber(arg))
    end)

    sampRegisterChatCommand('ui_settings', function()
        UI.settings_frame[0] = not UI.settings_frame[0]
    end)

    while true do
        wait(0)

        local warX = 600
        for playerId, data in pairs(playerSticks) do
            if data.cheat then
                renderFontDrawText(font, tostring(playerId), warX, 1000, 0xffffffff)
            end
            warX = warX + 20
        end
    end
end
