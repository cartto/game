player = {
    width = 0.6,
    height = 1.7,
    x = 0,
    y = 0,
    z = 4,
    yaw = 0,
    pitch = 0,
    speed = 20,
    velocityy = 0,
    grounded = true,
    name = "player"
}

sound_settings = {
    bgvol = 0.7 -- 0.7
}

shaders = {
    time = 12,
    daylight = 1,
    color = {0.36, 0.57, 0.81}
}

game = {
    plr = player,
    sounds = sound_settings,
    dev = {
        fps = false
    },
    camera = {
        fov = 60,
        lighting = shaders 
    }
}

