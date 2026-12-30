local Animator = {}
Animator.__index = Animator

-- one per sprite, so two of them animate apart
function Animator.new(sprite)
    return setmetatable({sprite = sprite, clips = {}, frame = 0, timer = 0, done = false}, Animator)
end

-- name, sheet, how many cells it holds, how many pass in a second
function Animator:add(name, texture, frames, fps, loop)
    self.clips[name] = {
        -- clip holds its sheet, so cache keeps it and playing it again reads nothing
        texture = assets.loadTexture(texture),
        frames = frames,
        step = 1.0 / (fps or 12),
        loop = loop ~= false
    }
end

function Animator:play(name)
    local clip = self.clips[name]

    if not clip or self.playing == name then
        return
    end

    self.playing = name
    self.frame = 0
    self.timer = 0
    self.done = false

    self.sprite.material.diffuse.texture.texture = clip.texture.key
    self.sprite.source = "Sheet"
    self.sprite.frames = Vector2.new(clip.frames, 1)
    self.sprite.frame = 0
end

-- clip that does not loop says so once it has shown its last cell
function Animator:finished()
    return self.done
end

function Animator:update(dt)
    local clip = self.clips[self.playing]

    if not clip or self.done then
        return
    end

    self.timer = self.timer + dt

    if self.timer < clip.step then
        return
    end

    self.timer = self.timer - clip.step
    self.frame = self.frame + 1

    if self.frame >= clip.frames then
        if clip.loop then
            self.frame = 0
        else
            self.frame = clip.frames - 1
            self.done = true
        end
    end

    self.sprite.frame = self.frame
end

return Animator
