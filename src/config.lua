CONFIG_PATH = BASE_PATH .. '\\config\\smth_tools.json'

Config = {
    places_list = {
        ['Склад 376'] = '/aplpos 1540.34 1342.43 10.91 107 104',
        ['Склад 41'] = '/aplpos 1552.85 1303.59 10.90 100 104',
        ['Конты'] = '/aplpos -1739.78 139.42 3.55 0 0',
        ['Автобазар'] = '/aplpos -2460.77 2694.09 1106.64 100 15'
    },
    streamzone = {
        sort = imgui.new.int(0),
        lines = imgui.new.int(20),
        org = imgui.new.bool(true),
        speed = imgui.new.bool(true),
        dist = imgui.new.bool(true),
        normalTextColor = imgui.ImVec4(0.5569, 0.6118, 0.5882, 1.0),
        warnTextColor = imgui.ImVec4(0.6588, 0.1961, 0.1961, 1.0),
        hideInRecon = imgui.new.bool(true)
    }
}
cjc.load(CONFIG_PATH, Config)
