-- Blox Golf v2.0.11
-- Quarter-Power Correction

local busy = false

local presets = {
    [5] = {
        power = 70,
        distance = 203,
        forwardStep = 30,
        forwardDelay = 5
    },
    [7] = {
        power = 50,
        distance = 155,
        forwardStep = 30,
        forwardDelay = 5
    },
    [8] = {
        power = 25,
        distance = 90,
        forwardStep = 18,
        forwardDelay = 5
    }
}

-- 100% swing: completely unchanged
local function FullSwing()
    PressMouseButton(1)
    Sleep(20)

    for i = 1, 40 do
        MoveMouseRelative(0, 10)
        Sleep(5)
    end

    Sleep(1000)

    for i = 1, 9 do
        MoveMouseRelative(0, -50)
        Sleep(2)
    end

    Sleep(200)
    ReleaseMouseButton(1)
end

-- Universal partial-power swing engine
local function PrecisionSwing(p)
    ReleaseMouseButton(1)
    Sleep(100)

    local x0, y0 = GetMousePosition()

    PressMouseButton(1)
    Sleep(150)

    -- Single-command backswing
    MoveMouseRelative(0, p.distance)

    Sleep(1000)

    local x1, y1 = GetMousePosition()

    -- Controlled forward swing
    local remaining = p.distance
    local forwardStart = GetRunningTime()

    while remaining > 0 do
        local step = math.min(
            p.forwardStep, remaining
        )

        MoveMouseRelative(0, -step)
        remaining = remaining - step

        Sleep(p.forwardDelay)
    end

    local forwardTime =
        GetRunningTime() - forwardStart

    Sleep(250)

    local x2, y2 = GetMousePosition()

    ReleaseMouseButton(1)
    Sleep(100)

    -- Diagnostic logging
    OutputLogMessage(
        "\n========== %d%% ==========\n",
        p.power
    )

    OutputLogMessage(
        "Commanded distance: %d\n",
        p.distance
    )

    OutputLogMessage(
        "Back displacement: %d\n",
        y1 - y0
    )

    OutputLogMessage(
        "Return error: %d\n",
        y2 - y0
    )

    OutputLogMessage(
        "Forward duration: %d ms\n",
        forwardTime
    )

    OutputLogMessage("Swing completed\n")
end

function OnEvent(event, arg)
    if event == "PROFILE_ACTIVATED" then
        EnablePrimaryMouseButtonEvents(true)
        ClearLog()
        OutputLogMessage("v2.0.11 LOADED\n")
    end

    if event == "PROFILE_DEACTIVATED" then
        ReleaseMouseButton(1)
        busy = false
    end

    if event == "MOUSE_BUTTON_PRESSED" then
        if busy then
            return
        end

        if arg == 4 or presets[arg] then
            busy = true

            local success, err = pcall(function()
                if arg == 4 then
                    FullSwing()
                else
                    PrecisionSwing(presets[arg])
                end
            end)

            if not success then
                ReleaseMouseButton(1)
                OutputLogMessage(
                    "ERROR: %s\n", tostring(err)
                )
            end

            busy = false
        end
    end
end