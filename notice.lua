local notifications = {}

notifications.list = {}

function notifications.show(message)
    notifications.list[#notifications.list + 1] = {
        text = tostring(message),
        time = 5
    }
end

function notifications.update(dt)
    for i = #notifications.list, 1, -1 do
        notifications.list[i].time = notifications.list[i].time - dt

        if notifications.list[i].time <= 0 then
            table.remove(notifications.list, i)
        end
    end
end

function notifications.draw(pass, camera, fov)
    if #notifications.list == 0 then return end

    local width, height = pass:getDimensions()

    pass:setViewPose(1, lovr.math.newMat4())
    pass:setProjection("orthographic")

    for i, notification in ipairs(notifications.list) do
        local y = 35 + (i - 1) * 32

        pass:setColor(0.015, 0.015, 0.018, 0.9)
        pass:plane(width / 2, y, 0, 360, 27, math.pi / 2, 1, 0, 0)

        pass:setColor(1, 1, 1, 1)
        local size = 30
        pass:text(notification.text, width / 2 - 165, y, 0.1, size
    )
    end

    pass:setViewPose(1, camera)
    pass:setProjection("perspective", fov)
end

return notifications