local ORDER = {
    "Assets/Scenes/Scene1.scene",
    "Assets/Scenes/Scene2.scene",
    "Assets/Scenes/Scene3.scene"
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
    print("press tab for the next scene")
end

function onUpdate(dt)
    if not input.isKeyPressed("TAB") then
        return
    end

    local at = indexOf(scene.current()) or #ORDER

    scene.load(ORDER[at % #ORDER + 1])
end
