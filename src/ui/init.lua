UI = {
    window = imgui.new.bool(true),
    settings_frame = imgui.new.bool(false),
    info_frame = imgui.new.bool(true),
    clock_frame = imgui.new.bool(true),
    tpmenu_frame = imgui.new.bool(true),
    stick_frame = imgui.new.bool(true),
    keylogger_frame = imgui.new.bool(true),
    szone_frame = imgui.new.bool(false),
    places_inputs = {},
    Components = {
        ClickableText = require('ui.components.clickable-text'),
        OutlineText = require('ui.components.outline-text'),
        OutlineTextAlign = require("ui.components.outline-text-align")
    },
    font = {
        Init = require('ui.fonts'),
        requiredSizes = { 16, 17, 18, 24 }
    }
}

for k, v in pairs(Config.places_list) do
    UI.places_inputs[k] = imgui.new.char[256](v)
end

imgui.OnInitialize(function()
    UI.font.Init(UI.font.requiredSizes)
end)

require('ui.frames.tp_menu')
require('ui.frames.info')
require('ui.frames.clock')
require('ui.frames.settings')
require('ui.frames.stick')
require('ui.frames.keylogger')
require("ui.frames.steamzone")
