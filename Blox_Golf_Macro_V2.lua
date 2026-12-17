function Swing(distance, fullPower, quarterPower)
    local startX, startY = GetMousePosition()
    local remaining = distance
    local steps = {}

    PressMouseButton(1)

    if quarterPower then
        Sleep(50)
    else
        Sleep(20)
    end

    -- Backswing
    while remaining > 0 do
        local step = math.min(10, remaining)
        steps[#steps + 1] = step
        MoveMouseRelative(0, step)
        remaining = remaining - step
        Sleep(5)
    end

    Sleep(1000)

    if fullPower then
        -- Original 100% swing
        for i = 1, 11 do
            MoveMouseRelative(0, -50)
            Sleep(2)
        end

    elseif quarterPower then
        -- Restored 25% swing
        for i = #steps, 1, -1 do
            MoveMouseRelative(0, -steps[i])
            Sleep(1)
        end

    else
        -- Unchanged 70% and 50% swings
        remaining = distance

        while remaining > 0 do
            local step = math.min(30, remaining)
            MoveMouseRelative(0, -step)
            remaining = remaining - step
            Sleep(5)
        end
    end

    if quarterPower then
        Sleep(250)
        ReleaseMouseButton(1)
        Sleep(50)
        MoveMouseTo(startX, startY)
    else
        Sleep(200)
        ReleaseMouseButton(1)
    end
end

function OnEvent(event, arg)
    if event == "MOUSE_BUTTON_PRESSED" then
        if arg == 4 then
            Swing(400, true, false)
        elseif arg == 5 then
            Swing(213, false, false)
        elseif arg == 7 then
            Swing(155, false, false)
        elseif arg == 8 then
            Swing(90, false, true)
        end
    end
end