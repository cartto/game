
local mapeditor = require("mapeditor")

devmenu = {
    open = false
}

local sounds = false

function drawdevmenu(ui, notice, bgnoise, concrete)
    ui.Begin("private menu", 30, 30)

    ui.Label("MAP SWITCHER")

    if ui.Button("MAP 01 - TRAINING") then
        loadmap(1)
        notice.show("Loaded Training")
    end

    if ui.Button("MAP 02 - PARKOUR") then
        loadmap(2)
        notice.show("Loaded Parkour")
    end

    ui.Separator()

    if ui.Button("test notification") then
        notice.show("tested!")
    end

    if ui.Button("bg noise") then
        sounds = not sounds
        bgnoise:setVolume(sounds and 0 or 0.7)
    end

    game.camera.fov = ui.SliderInt("fov", game.camera.fov, 60, 170)

    ui.Separator()
    ui.Label("player")
    ui.SameLine()
    ui.Label("name: " .. tostring(game.plr.name))

    mapeditor.draw(ui, concrete, notice)

    ui.End(pass)
end
