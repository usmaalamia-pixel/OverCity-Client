local SPAWN = { 1481.0, -1750.0, 15.5, 0 }      -- Los Santos, city hall
local HOSPITAL = { 1172.0, -1323.0, 15.4, 270 }
local START_MONEY, SALARY = 5000, 500
local VEHICLES = { [411] = true, [560] = true, [522] = true, [481] = true }
local lastTry, playerVehicle = {}, {}

local function message(player, text) outputChatBox("[Over City] " .. text, player, 255, 255, 255) end

local function spawn(player, x, y, z, rot, skin, interior, dimension)
    spawnPlayer(player, x, y, z, rot, skin, interior or 0, dimension or 0)
    fadeCamera(player, true)
    setCameraTarget(player, player)
end

local function loadPlayer(player, account)
    local x, y, z = getAccountData(account, "x"), getAccountData(account, "y"), getAccountData(account, "z")
    if not (x and y and z) then x, y, z = SPAWN[1], SPAWN[2], SPAWN[3] end
    spawn(player, x, y, z, SPAWN[4], getAccountData(account, "skin") or 0,
        getAccountData(account, "int"), getAccountData(account, "dim"))
    setPlayerMoney(player, getAccountData(account, "money") or START_MONEY)
    triggerClientEvent(player, "oc:loggedIn", resourceRoot)
    message(player, "Welcome! Press F2 for the vehicle menu.")
end

local function savePlayer(player, account)
    account = account or getPlayerAccount(player)
    if not account or isGuestAccount(account) then return end
    setAccountData(account, "money", getPlayerMoney(player))
    if isPedDead(player) then return end
    local x, y, z = getElementPosition(player)
    setAccountData(account, "x", x); setAccountData(account, "y", y); setAccountData(account, "z", z)
    setAccountData(account, "int", getElementInterior(player))
    setAccountData(account, "dim", getElementDimension(player))
    setAccountData(account, "skin", getElementModel(player))
end

addEvent("oc:auth", true)
addEventHandler("oc:auth", resourceRoot, function(mode, name, password)
    local player = client
    if not player or not isGuestAccount(getPlayerAccount(player)) then return end
    if lastTry[player] and getTickCount() - lastTry[player] < 2000 then return message(player, "Please wait a moment.") end
    lastTry[player] = getTickCount()
    if type(name) ~= "string" or type(password) ~= "string" or #name < 3 or #name > 22 or #password < 6 or #password > 30 then
        return message(player, "Name needs 3+ characters and password 6+.")
    end
    if mode == "register" then
        if getAccount(name) then return message(player, "That name is taken.") end
        if not addAccount(name, password) then return message(player, "Could not create the account (check aclrequest).") end
    end
    local account = getAccount(name, password)
    if not account or not logIn(player, account, password) then
        message(player, "Wrong name or password.")
    end
end)

addEventHandler("onPlayerLogin", root, function(_, account) loadPlayer(source, account) end)
addEventHandler("onPlayerLogout", root, function(account) savePlayer(source, account) end)

addEventHandler("onPlayerWasted", root, function()
    local player, skin = source, getElementModel(source)
    setTimer(function()
        if isElement(player) then spawn(player, HOSPITAL[1], HOSPITAL[2], HOSPITAL[3], HOSPITAL[4], skin) end
    end, 5000, 1)
end)

addEventHandler("onPlayerQuit", root, function()
    savePlayer(source)
    if isElement(playerVehicle[source]) then destroyElement(playerVehicle[source]) end
    playerVehicle[source], lastTry[source] = nil, nil
end)

addEventHandler("onResourceStop", resourceRoot, function()
    for _, player in ipairs(getElementsByType("player")) do savePlayer(player) end
end)

addEvent("oc:vehicle", true)
addEventHandler("oc:vehicle", resourceRoot, function(model)
    local player = client
    if not player or isGuestAccount(getPlayerAccount(player)) or not VEHICLES[model] then return end
    if isPedDead(player) or isPedInVehicle(player) or getElementInterior(player) ~= 0 then return end
    if isElement(playerVehicle[player]) then destroyElement(playerVehicle[player]) end
    local x, y, z = getElementPosition(player)
    playerVehicle[player] = createVehicle(model, x + 3, y, z + 0.5)
    setElementDimension(playerVehicle[player], getElementDimension(player))
end)

-- salary and autosave every 10 minutes
setTimer(function()
    for _, player in ipairs(getElementsByType("player")) do
        if not isGuestAccount(getPlayerAccount(player)) then
            givePlayerMoney(player, SALARY)
            savePlayer(player)
            message(player, "Salary received: $" .. SALARY)
        end
    end
end, 600000, 0)
