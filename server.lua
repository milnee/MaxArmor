local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent('qb-armour:giveArmorToPlayer')
AddEventHandler('qb-armour:giveArmorToPlayer', function(targetId)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local TargetPlayer = QBCore.Functions.GetPlayer(targetId)

    if Player and TargetPlayer then
        -- Optional: add permission check here to restrict who can use this command

        -- Trigger client event for the target player to set armor
        TriggerClientEvent('qb-armour:setArmor', targetId)
        TriggerClientEvent('QBCore:Notify', src, "Armor given to player ID " .. targetId, "success")
    else
        TriggerClientEvent('QBCore:Notify', src, "Player not found", "error")
    end
end)
