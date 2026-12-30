local FONT = "Assets/Fonts/PressStart2P.ttf"
local SPEED = 5.0
local SENSITIVITY = 0.003

local UP = Vector3.new(0, 1, 0)
local RIGHT = Vector3.new(1, 0, 0)

local yaw, pitch = 0, 0

function onStart()
    input.setCursorLocked(true)
end

function onDestroy()
    input.setCursorLocked(false)
end

function onUpdate(dt)
    if input.isKeyPressed("MOUSE_LEFT") then
        input.setCursorLocked(true)
    end

    if input.isKeyPressed("ESCAPE") then
        input.setCursorLocked(false)
    end

    if not input.isCursorLocked() then
        return
    end

    local x, y = input.mouseDelta()

    yaw = yaw - x * SENSITIVITY
    pitch = math.max(-1.5, math.min(1.5, pitch - y * SENSITIVITY))

    local move = Vector3.new(0, 0, 0)

    if input.isKeyDown("W") then move.z = move.z - 1 end
    if input.isKeyDown("S") then move.z = move.z + 1 end
    if input.isKeyDown("A") then move.x = move.x - 1 end
    if input.isKeyDown("D") then move.x = move.x + 1 end

    local transform = get("TransformComponent")
    local turn = Quaternion.fromAxisAngle(UP, yaw)

    transform.rotation = turn * Quaternion.fromAxisAngle(RIGHT, pitch)
    transform.position = transform.position + turn * move:normalize() * (SPEED * dt)
end

local function drawName(canvas, id)
    local top = world.get(id, "TransformComponent").worldPosition + UP * 0.8
    local x, y = camera.project(top)

    if not x then
        return
    end

    local name = world.get(id, "IdentityComponent").name
    local width, height = canvas:measure(FONT, name, 16)

    canvas:text(FONT, name, x - width / 2, y - height, 16, 1, 1, 1)
end

function onCanvasDraw(canvas)
    local width, height = canvas:size()
    local x, y = width / 2, height / 2

    canvas:rect(x - 8, y, 17, 1, 1, 1, 1)
    canvas:rect(x, y - 8, 1, 17, 1, 1, 1)

    local origin, direction = camera.ray(x, y)
    local hit = origin and physics.raycast(origin, direction, 100)

    if hit and world.get(hit.entity, "IdentityComponent").name ~= "Ground" then
        drawName(canvas, hit.entity)
    end
end
