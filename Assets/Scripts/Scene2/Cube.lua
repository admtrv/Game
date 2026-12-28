local hit = false

function onCollisionEnter(other, point, normal, depth)
    -- only player counts
    local identity = world.get(other, "IdentityComponent")

    if not identity.valid or identity.tag ~= "player" then
        return
    end

    -- first touch scores and paints, the rest are free rides
    if hit then
        return
    end

    hit = true

    local renderable = get("RenderableComponent").renderable

    if renderable.valid then
        renderable.material.diffuse.color = Vector3.new(math.random(), math.random(), math.random())
    end

    events.emit("cube_hit", 1)
end
