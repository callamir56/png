local ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback('PNGCommunity:ChecksMoney', function(source, cb, min)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then
        cb(false)
        return
    end
    if min == nil then
        print('[ERR] checkMoney.lua: min is required')
        cb(false)
        return
    end
    cb(xPlayer.money > min)
end)
