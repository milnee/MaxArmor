local QBCore = exports['qb-core']:GetCoreObject()

local function giveMaxArmor()
    local ped = PlayerPedId()
    local maxArmor = 100
    local currentArmor = GetPedArmour(ped)

    print("Current armor: " .. currentArmor)  -- debug print

    if currentArmor < maxArmor then
        SetPedArmour(ped, maxArmor)
        print("Armor set to max")  -- debug print
        TriggerEvent('QBCore:Notify', "Armor replenished to max!", "success")
    else
        print("Armor already max")  -- debug print
        TriggerEvent('QBCore:Notify', "You already have max armor!", "error")
    end
end

RegisterCommand('maxarmor', giveMaxArmor)
RegisterCommand('maxarmour', giveMaxArmor)
RegisterCommand('armour', giveMaxArmor)

-- Listen for server event to set armor on client
RegisterNetEvent('qb-armour:setArmor')
AddEventHandler('qb-armour:setArmor', function()
    giveMaxArmor()
end)

-- Command to give armour to other player (client triggers server)
RegisterCommand('givearmour', function(source, args)
    local targetId = tonumber(args[1])
    if targetId then
        TriggerServerEvent('qb-armour:giveArmorToPlayer', targetId)
    else
        TriggerEvent('QBCore:Notify', "Invalid player ID", "error")
    end
end)
