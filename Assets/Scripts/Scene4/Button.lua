local FONT = "Assets/Fonts/PressStart2P.ttf"
local WIDTH, HEIGHT = 240, 44

local clicks = 0
local scrolled = 0

function onUpdate(dt)
    scrolled = scrolled + input.mouseScroll()
end

local function button(canvas, title, x, y)
    local mouseX, mouseY = input.mousePosition()
    local hovered = mouseX >= x and mouseX < x + WIDTH and mouseY >= y and mouseY < y + HEIGHT
    local color = hovered and (input.isKeyDown("MOUSE_LEFT") and 0.8 or 0.5) or 0.25

    local textWidth, textHeight = canvas:measure(FONT, title, 16)

    canvas:rect(x, y, WIDTH, HEIGHT, color, 0.2, 0.2)
    canvas:text(FONT, title, x + (WIDTH - textWidth) / 2, y + (HEIGHT - textHeight) / 2, 16, 1, 1, 1)

    return hovered and input.isKeyPressed("MOUSE_LEFT")
end

function onCanvasDraw(canvas)
    local width, height = canvas:size()
    local mouseX, mouseY = input.mousePosition()

    if button(canvas, "CLICK", (width - WIDTH) / 2, (height - HEIGHT) / 2) then
        clicks = clicks + 1
        audio.play("Assets/Sounds/Click.wav")
    end

    local lines = {
        string.format("size %.0f %.0f", width, height),
        string.format("mouse %.0f %.0f", mouseX, mouseY),
        string.format("clicks %d", clicks),
        string.format("scroll %.1f", scrolled)
    }

    for i, line in ipairs(lines) do
        canvas:text(FONT, line, 16, 16 + (i - 1) * 22, 14, 1, 1, 1)
    end
end
