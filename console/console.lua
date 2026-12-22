local cmd = require("console.commands")

local console = {}

console.open = false
console.InputText = ""
console.history = {}
console.maxhistory = 12
console.LastInputText = ""

function console.toggle()
    console.open = not console.open
end

function console.keypressed(key)
    if key == "=" then
        console.ignoreK = true
        console.toggle()
    return
    end

  if not console.open then return end

  if key == "return" then
    if console.InputText ~= "" then
      console.LastInputText = console.InputText
      console.history[#console.history + 1] = console.LastInputText
      
      local args = string.split(console.InputText, "\32")
      local cmdname = table.remove(args, 1)
      cmd:run(cmdname, table.unpack(args))
      console.InputText = ""
    end
  elseif key == "backspace" then
    console.InputText = console.InputText:sub(1, -2)
  end
end

function console.textinput(text)
  if text == "=" then
    if console.ignoreK then
      console.ignoreK = false
      return
    end
  end

  if console.open then
    console.InputText = console.InputText .. text
  end
end

function console.draw(pass, camera, fov)
  if not console.open then return end

  local width, height = pass:getDimensions()

  -- screen space
  local identity = lovr.math.newMat4()
  pass:setViewPose(1, identity)
  pass:setProjection("orthographic")

  -- ui rendering settings
  pass:setDepthTest()
  pass:setDepthWrite(false)
  pass:setCullMode("none")
  pass:setMaterial()
  pass:setShader()

  -- main console background
  pass:setColor(0.015, 0.015, 0.018, 0.96)
  pass:plane(width / 2, height * 0.23, 0, width, height * 0.46, math.pi / 2, 1, 0, 0)

  -- red top bar
  pass:setColor(0.65, 0.025, 0.045, 1)
  pass:plane(width / 2, 21, 0.1, width, 42, math.pi / 2, 1, 0, 0)

  -- title
  pass:setColor(1, 1, 1, 1)
  pass:text("console", 12, 21, 0.2, 22, 0, 0, 0, 1, 0, "left")

  -- command history
  for i = 1, math.min(#console.history, console.maxhistory) do
    local index = #console.history - math.min(#console.history, console.maxhistory) + i
    local y = 65 + i * 25

    pass:setColor(0.8, 0.8, 0.8, 1)
    pass:text("> " .. console.history[index], 12, y, 0.2, 17, 0, 0, 0, 1, 0, "left")
  end

  -- input background
  pass:setColor(0.045, 0.045, 0.05, 1)
  pass:plane(width / 2, height * 0.40, 0.1, width - 24, 38, math.pi / 2, 1, 0, 0)

  -- input text
  pass:setColor(1, 1, 1, 1)
  pass:text("> " .. console.InputText .. "_", 12, height * 0.40, 0.2, 18, 0, 0, 0, 1, 0, "left")

  -- restore rendering
  pass:setDepthWrite(true)
  pass:setCullMode("back")
  pass:setViewPose(1, camera)
  pass:setProjection("perspective", fov)
end


return console
