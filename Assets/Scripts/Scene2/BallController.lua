local SPEED = 12.0

function onStart()
    print("ball controller ready, wasd to roll")
end

function onFixedUpdate(dt)
    local push = Vector3.new(0, 0, 0)

    if input.isKeyDown("W") then push.z = push.z - SPEED end
    if input.isKeyDown("S") then push.z = push.z + SPEED end
    if input.isKeyDown("A") then push.x = push.x - SPEED end
    if input.isKeyDown("D") then push.x = push.x + SPEED end

    body.addForce(push)
end
