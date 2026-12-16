ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
local CopsConnected  = 0
function CountCops()
	local xPlayers = ESX.GetPlayers()
	CopsConnected = 0
	for i=1, #xPlayers, 1 do
		local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
		if xPlayer.job.name == 'ambulance' then
			CopsConnected = CopsConnected + 1
		end
	end
	Citizen.SetTimeout(120 * 1000, CountCops)
end

CountCops()

ESX.RegisterServerCallback('PNG_healing:system', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)

	cb(CopsConnected)
end)

ESX.RegisterServerCallback('PNG_healing:moneyamount', function(source, cb)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.money >= 500 then
		cb(true)
	else
		cb(false)
	end
end)

RegisterServerEvent('PNG_healing:removemoney')
AddEventHandler('PNG_healing:removemoney', function()
	local xPlayer = ESX.GetPlayerFromId(source)
	xPlayer.removeMoney(500)
end)