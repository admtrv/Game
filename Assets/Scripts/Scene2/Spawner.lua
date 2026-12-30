local SPAWN_EVERY = 1.0
local KEEP = 3

local alive = {}

local function spawn()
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

function onStart()
    print("spawner ready")

    start(function()
        while true do
            wait(SPAWN_EVERY)
            spawn()
        end
    end)
end
