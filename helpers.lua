require("globals")
function box(x, y, z, sx, sy, sz, r, g, b, texture)
    objects[#objects + 1] = {
        x = x,
        y = y,
        z = z,
        sx = sx,
        sy = sy,
        sz = sz,
        r = r,
        g = g,
        b = b,
        texture = texture
    }
end


function viewbox(pass, cx, cy, cz, x, y, z, sx, sy, sz, r, g, b)
    local sinyaw = math.sin(player.yaw)
    local cosyaw = math.cos(player.yaw)

    local wx = cx + x * cosyaw + z * sinyaw
    local wz = cz - x * sinyaw + z * cosyaw
    local wy = cy + y

    pass:setMaterial(concrete)
    pass:setColor(r, g, b)
    pass:box(wx, wy, wz, sx, sy, sz, player.yaw, 0, 1, 0)
end

function string.split(str, separator)
  local result = {}
  separator = separator or "%s"

  for value in str:gmatch("([^" .. separator .. "]+)") do
    result[#result + 1] = value
  end

  return result
end

function table.unpack(tbl, i, j)
  i = i or 1
  j = j or #tbl

  if i > j then
    return
  end

  return tbl[i], table.unpack(tbl, i + 1, j)
end