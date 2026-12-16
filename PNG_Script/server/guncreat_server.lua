ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback('esx_guncreator:itemamount', function(source, cb, item)
	local xPlayer = ESX.GetPlayerFromId(source)
	local quantity = xPlayer.getInventoryItem('iron').count
	cb(quantity)
end)

RegisterServerEvent('esx_guncreator:givegun')
AddEventHandler('esx_guncreator:givegun', function(gunname)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	xPlayer.addWeapon(gunname,0)
end)

RegisterServerEvent('esx_guncreator:removeitemiron')
AddEventHandler('esx_guncreator:removeitemiron', function(itemcount)
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	xPlayer.removeInventoryItem('iron', itemcount)
end)