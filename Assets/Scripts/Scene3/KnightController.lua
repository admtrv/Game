local Animator = require("Assets.Scripts.Scene3.SpriteAnimator")

local SPEED = 4.0
local JUMP = 7.0

local anim
local facing = 1

-- what the knight is doing, each state names the clip that shows it
local state = "idle"

-- sensor hung under the feet says when there is ground, which beats measuring it
-- from here since it knows nothing of how tall the body happens to be
local onGround = false

-- rising turns into falling and never back, since speed hovers around zero at the
-- top of a jump and reading it each step would flicker between the two
local function decide(was, standing, vx, vy)
    if standing then
        return math.abs(vx) > 0.1 and "run" or "idle"
    end

    if was == "fall" or vy <= 0.0 then
        return "fall"
    end

    return "jump"
end

function onStart()
    local sprite = get("RenderableComponent").renderable

    anim = Animator.new(sprite)

    anim:add("idle", "Assets/Sprites/Knight/_Idle.png", 10, 8)
    anim:add("run",  "Assets/Sprites/Knight/_Run.png", 10, 12)
    anim:add("jump", "Assets/Sprites/Knight/_Jump.png", 3, 10, false)
    anim:add("fall", "Assets/Sprites/Knight/_Fall.png", 3, 10)

    anim:play("idle")

    events.on("grounded", function(standing)
        onGround = standing
    end)
end

function onUpdate(dt)
    anim:update(dt)
end

function onFixedUpdate(dt)
    local body = get("RigidBodyComponent")
    local velocity = body.velocity

    -- walking is a speed the knight holds, not a push that piles up
    local wanted = 0

    if input.isKeyDown("A") then wanted = wanted - 1 end
    if input.isKeyDown("D") then wanted = wanted + 1 end

    velocity.x = wanted * SPEED

    if onGround and input.isKeyDown("SPACE") then
        velocity.y = JUMP
    end

    body.velocity = velocity

    -- sprite is drawn facing right, going the other way reads it mirrored, which
    -- costs nothing where a negative scale would turn the quad inside out
    if wanted ~= 0 and wanted ~= facing then
        facing = wanted

        get("RenderableComponent").renderable.material.diffuse.texture.flipU = facing < 0
    end

    local was = state

    state = decide(state, onGround, velocity.x, velocity.y)
    anim:play(state)

    if state == "jump" and was ~= "jump" then
        audio.play("Assets/Sounds/Jump.wav", 0.5)
    end
end
