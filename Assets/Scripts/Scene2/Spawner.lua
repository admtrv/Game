local SPAWN_EVERY = 1.0
local KEEP = 3

local timer = 0
local born = 0
local alive = {}

function onStart()
    print("spawner ready")
end

function onUpdate(dt)
    timer = timer + dt

    if timer < SPAWN_EVERY then
        return
    end

    timer = 0
    born = born + 1
    
    local id = world.instantiate("Assets/Prefabs/Cube.prefab")

    if not id then
        return
    end

    world.get(id, "TransformComponent").position = Vector3.new(math.random() * 4 - 2, 6, math.random() * 4 - 2)

    print("spawned " .. id)

    -- oldest cube goes when there are too many
    table.insert(alive, id)

    if #alive > KEEP then
        local old = table.remove(alive, 1)
        world.destroy(old)
        print("destroyed " .. old)
    end
end
