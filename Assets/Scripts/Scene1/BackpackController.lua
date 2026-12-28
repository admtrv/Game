local time = 0

function onStart()
    print("backpack controller started")
end

function onUpdate(dt)
    time = time + dt

    local transform = get("TransformComponent")
    local p = transform.position

    transform.position = Vector3.new(p.x, 1.0 + math.sin(time * 2) * 0.5, p.z)
end
