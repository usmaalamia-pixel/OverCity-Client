local sw, sh = guiGetScreenSize()
local loginWindow, vehicleWindow, logged

local function showLogin()
    loginWindow = guiCreateWindow((sw - 360) / 2, (sh - 240) / 2, 360, 240, "Over City", false)
    guiWindowSetSizable(loginWindow, false)
    guiCreateLabel(30, 35, 300, 20, "Account name", false, loginWindow)
    local name = guiCreateEdit(30, 55, 300, 30, getPlayerName(localPlayer), false, loginWindow)
    guiCreateLabel(30, 95, 300, 20, "Password", false, loginWindow)
    local pass = guiCreateEdit(30, 115, 300, 30, "", false, loginWindow)
    guiEditSetMasked(pass, true)
    local function button(x, text, mode)
        local b = guiCreateButton(x, 170, 140, 40, text, false, loginWindow)
        addEventHandler("onClientGUIClick", b, function()
            triggerServerEvent("oc:auth", resourceRoot, mode, guiGetText(name), guiGetText(pass))
        end, false)
    end
    button(30, "Log in", "login")
    button(190, "Register", "register")
    showCursor(true)
    guiSetInputMode("no_binds_when_editing")
end

addEventHandler("onClientResourceStart", resourceRoot, function()
    setCameraMatrix(1400, -1400, 120, 1480, -1750, 20)
    fadeCamera(true)
    showLogin()
end)

addEvent("oc:loggedIn", true)
addEventHandler("oc:loggedIn", resourceRoot, function()
    logged = true
    if isElement(loginWindow) then destroyElement(loginWindow) end
    showCursor(false)
end)

addEventHandler("onClientRender", root, function()
    if not logged then return end
    dxDrawRectangle(20, sh / 2 - 20, 260, 40, tocolor(31, 33, 48, 200))
    dxDrawText("OVER CITY  |  " .. getPlayerName(localPlayer), 32, sh / 2 - 20, 280, sh / 2 + 20,
        tocolor(255, 255, 255), 1, "default-bold", "left", "center")
end)

bindKey("F2", "down", function()
    if not logged then return end
    if isElement(vehicleWindow) then
        destroyElement(vehicleWindow)
        return showCursor(false)
    end
    vehicleWindow = guiCreateWindow((sw - 240) / 2, (sh - 240) / 2, 240, 240, "Vehicles", false)
    for i, v in ipairs({ { 411, "Infernus" }, { 560, "Sultan" }, { 522, "NRG-500" }, { 481, "BMX" } }) do
        local b = guiCreateButton(20, 30 + (i - 1) * 48, 200, 38, v[2], false, vehicleWindow)
        addEventHandler("onClientGUIClick", b, function()
            triggerServerEvent("oc:vehicle", resourceRoot, v[1])
            destroyElement(vehicleWindow)
            showCursor(false)
        end, false)
    end
    showCursor(true)
end)
