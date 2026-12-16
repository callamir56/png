local ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('3dme:shareDisplay')
AddEventHandler('3dme:shareDisplay', function(data, msg)
    local source = source 
    TriggerClientEvent("3dme:triggerDisplay", -1, data, source, msg)
end)

RegisterServerEvent('3dme:shareDisplayDo')
AddEventHandler('3dme:shareDisplayDo', function(data, msg)
    local source = source 
    TriggerClientEvent("3dme:triggerDisplayDo", -1, data, source, msg)
end)
