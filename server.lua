local playerWeights = {}
local lastUpdate = {}

local function SendNotify(src, msg, msgType)
    if not Config.Notify then return end
    TriggerClientEvent('ox_lib:notify', src, {
        title = 'Inventory',
        description = msg,
        type = msgType or 'inform',
        position = 'top'
    })
end

local function GetBagBonus(drawable)
    drawable = tonumber(drawable) or 0
    return Config.Bags[drawable] or 0
end

local function SetWeight(src, drawable, silent)
    drawable = tonumber(drawable) or 0

    local extra = GetBagBonus(drawable)
    local newWeight = Config.BaseWeight + extra

    if playerWeights[src] == newWeight then
        return
    end

    playerWeights[src] = newWeight
    exports.ox_inventory:SetMaxWeight(src, newWeight)

    if silent then return end

    if extra > 0 then
        SendNotify(src, ('Bag %s on, max weight %skg'):format(drawable, newWeight / 1000), 'success')
    else
        SendNotify(src, ('Bag removed, max weight %skg'):format(Config.BaseWeight / 1000), 'inform')
    end
end

RegisterNetEvent('jp_bagweight:updateBag', function(drawable)
    local src = source
    local timer = GetGameTimer()

    if lastUpdate[src] and (timer - lastUpdate[src]) < Config.MinRefresh then
        return
    end

    lastUpdate[src] = timer

    drawable = tonumber(drawable) or 0
    SetWeight(src, drawable, false)
end)

RegisterCommand('refreshbagweight', function(source)
    local src = source
    if src <= 0 then return end

    TriggerClientEvent('jp_bagweight:forceRefresh', src)
end, false)

AddEventHandler('playerDropped', function()
    playerWeights[source] = nil
    lastUpdate[source] = nil
end)

AddEventHandler('onResourceStart', function(res)
    if res ~= GetCurrentResourceName() then return end

    for _, id in pairs(GetPlayers()) do
        id = tonumber(id)
        if id then
            TriggerClientEvent('jp_bagweight:forceRefresh', id)
        end
    end
end)

RegisterNetEvent('QBCore:Server:OnPlayerLoaded', function()
    local src = source
    Wait(2000)
    TriggerClientEvent('jp_bagweight:forceRefresh', src)
end)

RegisterNetEvent('QBCore:Server:OnPlayerUnload', function()
    local src = source
    playerWeights[src] = nil
    lastUpdate[src] = nil
end)