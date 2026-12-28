local FONT = "Assets/Fonts/PressStart2P.ttf"
local MARGIN = 16

local score = 0

function onStart()
    events.on("cube_hit", function(points)
        score = score + points
    end)
end

function onCanvasDraw(canvas)
    canvas:text(FONT, "SCORE: " .. score, MARGIN, MARGIN, 20, 1, 1, 1)
end
