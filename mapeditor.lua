
local editor = { parts = {}, selected = 1 }
local editorPage = 1

local defaults = {
    x = 0, y = 0.5, z = 0,
    sx = 2, sy = 0.5, sz = 2
}

local function round(v)
    return math.floor(v * 100 + 0.5) / 100
end

local function selected()
    return editor.parts[editor.selected]
end

local function removePart(p)
    for i, object in ipairs(objects) do
        if object == p then
            table.remove(objects, i)
            break
        end
    end
end

local function addpart(concrete)
    local p = {
        x = defaults.x, y = defaults.y, z = defaults.z,
        sx = defaults.sx, sy = defaults.sy, sz = defaults.sz,
        r = 0.8, g = 0.8, b = 0.8,
        texture = concrete
    }

    objects[#objects + 1] = p
    editor.parts[#editor.parts + 1] = p
    editor.selected = #editor.parts
end

function editor.newmap(concrete)
    objects = {}
    editor.parts = {}
    editor.selected = 1

    box(0, -0.25, 0, 12, 0.5, 12, 0.8, 0.8, 0.8, concrete)
    editor.parts[1] = objects[#objects]
end

function editor.undo()
    local p = editor.parts[#editor.parts]
    if not p then return end

    removePart(p)
    table.remove(editor.parts)
    editor.selected = math.max(1, #editor.parts)
end

function editor.delete()
    local p = selected()
    if not p then return end

    removePart(p)
    table.remove(editor.parts, editor.selected)
    editor.selected = math.max(1, math.min(editor.selected, #editor.parts))
end

function editor.export()
    local lines = { "function custommap(concrete)", "" }

    for _, p in ipairs(editor.parts) do
        lines[#lines + 1] = string.format(
            "    box(%.2f, %.2f, %.2f, %.2f, %.2f, %.2f, %.2f, %.2f, %.2f, concrete)",
            p.x, p.y, p.z, p.sx, p.sy, p.sz, p.r, p.g, p.b
        )
    end

    lines[#lines + 1] = ""
    lines[#lines + 1] = "end"

    local code = table.concat(lines, "\n")
    local success, err = lovr.filesystem.write("custom_map.lua", code)

    if not success then
        print("MAP EXPORT FAILED: " .. tostring(err))
        return false
    end

    print("MAP EXPORTED:")
    print(code)
    print("Location: " .. lovr.filesystem.getSaveDirectory() .. "/custom_map.lua")
    return true
end

function editor.draw(ui, concrete, notice)
    ui.Separator()
    ui.Label("MAP EDITOR | " .. #editor.parts .. " OBJECTS")

    if ui.Button("BUILD") then editorPage = 1 end
    ui.SameLine()
    if ui.Button("POSITION") then editorPage = 2 end
    ui.SameLine()
    if ui.Button("SIZE") then editorPage = 3 end
    ui.SameLine()
    if ui.Button("EXPORT") then editorPage = 4 end

    ui.Separator()

    if editorPage == 1 then
        if ui.Button("NEW MAP") then
            editor.newmap(concrete)
            notice.show("New map created")
        end

        if ui.Button("+ PLATFORM") then addpart(concrete) end

        if ui.Button("+ WALL") then
            defaults.sx, defaults.sy, defaults.sz = 4, 3, 0.5
            addpart(concrete)
            defaults.sx, defaults.sy, defaults.sz = 2, 0.5, 2
        end

        if ui.Button("UNDO") then editor.undo() end
        if ui.Button("DELETE") then editor.delete() end

        ui.Separator()

        if ui.Button("< PREVIOUS") then
            editor.selected = math.max(1, editor.selected - 1)
        end

        ui.SameLine()

        if ui.Button("NEXT >") then
            editor.selected = math.min(#editor.parts, editor.selected + 1)
        end

        ui.Label("Selected: " .. editor.selected .. "/" .. #editor.parts)

    elseif editorPage == 2 or editorPage == 3 then
        local p = selected()

        if not p then
            ui.Label("Add an object first")
            return
        end

        if editorPage == 2 then
            ui.Label("POSITION")
            p.x = round(ui.SliderFloat("X", p.x, -50, 50))
            p.y = round(ui.SliderFloat("Y", p.y, -10, 50))
            p.z = round(ui.SliderFloat("Z", p.z, -50, 50))
        else
            ui.Label("DIMENSIONS")
            p.sx = math.max(0.5, round(ui.SliderFloat("WIDTH", p.sx, 0.5, 30)))
            p.sy = math.max(0.5, round(ui.SliderFloat("HEIGHT", p.sy, 0.5, 30)))
            p.sz = math.max(0.5, round(ui.SliderFloat("DEPTH", p.sz, 0.5, 30)))

            ui.Separator()
            ui.Label("COLOR")
            p.r = round(ui.SliderFloat("RED", p.r, 0, 1))
            p.g = round(ui.SliderFloat("GREEN", p.g, 0, 1))
            p.b = round(ui.SliderFloat("BLUE", p.b, 0, 1))
        end

    elseif editorPage == 4 then
        ui.Label("EXPORT YOUR CUSTOM MAP")

        if ui.Button("EXPORT MAP LUA") then
            notice.show(editor.export() and "Map exported!" or "Export failed!")
        end
    end
end

return editor
