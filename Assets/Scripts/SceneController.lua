local ORDER = {
    "Assets/Scenes/Scene1.scene",
    "Assets/Scenes/Scene2.scene",
    "Assets/Scenes/Scene3.scene",
    "Assets/Scenes/Scene4.scene",
    "Assets/Scenes/Scene5.scene"
}

local function indexOf(key)
    for i, name in ipairs(ORDER) do
        if name == key then
            return i
        end
    end

    return nil
end

function onStart()
    print("press tab for the next scene, p to pause")
end

function onUpdate(dt)
    if input.isKeyPressed("P") then
        if game.isPaused() then game.resume() else game.pause() end
    end

    if not input.isKeyPressed("TAB") then
        return
    end

    local at = indexOf(scene.current()) or #ORDER

    game.resume()
    scene.load(ORDER[at % #ORDER + 1])
end
