
devmenu = { open = false }

local sounds = false

function drawdevmenu(ui, notice, bgnoise, concrete)
    ui.Begin("private menu", 30, 30)

    if ui.Button("test notification") then
        notice.show("tested!")
    end

    if ui.Button("bg noise") then
        sounds = not sounds
        bgnoise:setVolume(sounds and 0 or 0.7)
    end

    ui.Separator()
    ui.Label("maps")

    for _, map in ipairs({ "dev", "parkour" }) do
        if ui.Button(map == "dev" and "starting room" or map) then
            setmap(map, concrete)
        end
    end

    ui.Label("current: " .. tostring(currentmap or "dev"))
    ui.Separator()

    game.camera.fov = ui.SliderInt("fov", game.camera.fov, 60, 170)

    ui.Separator()
    ui.Label("player")
    ui.SameLine()
    ui.Label("name: " .. tostring(game.plr.name))

    ui.End(pass)
end