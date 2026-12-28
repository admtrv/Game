-- trigger hung under the feet, it says whether there is ground to stand on
--
-- put it on a child entity with a flat trigger collider just below the body, and
-- whoever carries it listens for "grounded"

local TAG = "ground"

-- counted by whom, since standing across two tiles is two touches and leaving one
-- of them must not read as leaving the ground
local touching = {}

local function report()
    events.emit("grounded", next(touching) ~= nil)
end

function onTriggerEnter(other)
    local identity = world.get(other, "IdentityComponent")

    if identity.valid and identity.tag == TAG then
        touching[other] = true
        report()
    end
end

function onTriggerExit(other)
    if touching[other] then
        touching[other] = nil
        report()
    end
end
