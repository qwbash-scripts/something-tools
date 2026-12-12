return function(text, color, colorHovered, colorClicked, outlineSize, outlineColor, modKeyState, modKey)
    local size = imgui.CalcTextSize(text)
    local pos = imgui.GetCursorScreenPos()
    local isHovered = imgui.IsMouseHoveringRect(pos, pos + size, false)
    local isClicked = isHovered and imgui.IsMouseClicked(0)

    if isHovered then
        imgui.SetMouseCursor(imgui.MouseCursor.Hand)
    end

    local c = isHovered and (isClicked and colorClicked or colorHovered) or color

    UI.Components.OutlineText(text, c, outlineSize, outlineColor)

    if modKeyState then
        return isClicked, modKey
    else
        return isClicked
    end
end
