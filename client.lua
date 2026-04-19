local lastBag = nil

local function GetCurrentBag()
    if GetResourceState('illenium-appearance') ~= 'started' then
        return 0
    end

    local ped = PlayerPedId()
    if not ped or ped == 0 then
        return 0
    end

    local success, data = pcall(function()
        return exports['illenium-appearance']:getPedAppearance(ped)
    end)

    if not success or not data then
        return 0
    end

    if not data.components then
        return 0
    end

    for i = 1, #data.components do
        local comp = data.components[i]

        if comp and comp.component_id == Config.BagComponent then
            return tonumber(comp.drawable) or 0
        end
    end

    return 0
end

local function RefreshBag(force)
    local bag = GetCurrentBag()

    if force or bag ~= lastBag then
        lastBag = bag
        TriggerServerEvent('jp_bagweight:updateBag', bag)
    end
end

CreateThread(function()
    Wait(5000)

    while true do
        RefreshBag(false)
        Wait(Config.CheckTime)
    end
end)

AddEventHandler('onClientResourceStart', function(res)
    if res ~= GetCurrentResourceName() then return end
    Wait(4000)
    RefreshBag(true)
end)

AddEventHandler('onResourceStart', function(res)
    if res ~= 'illenium-appearance' then return end
    Wait(4000)
    RefreshBag(true)
end)

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    Wait(4000)
    RefreshBag(true)
end)

RegisterNetEvent('jp_bagweight:forceRefresh', function()
    Wait(500)
    RefreshBag(true)
end)