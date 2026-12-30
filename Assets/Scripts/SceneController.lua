local ORDER = {
    "Assets/Scenes/Scene1.scene",
    "Assets/Scenes/Scene2.scene",
    "Assets/Scenes/Scene3.scene",
    "Assets/Scenes/Scene4.scene"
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
        time.setScale(time.getScale() == 0 and 1 or 0)
    end

    if not input.isKeyPressed("TAB") then
        return
    end

    local at = indexOf(scene.current()) or #ORDER

    time.setScale(1)
    scene.load(ORDER[at % #ORDER + 1])
end
