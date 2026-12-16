
ESX                = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterNetEvent("PNG:Community:peds")
AddEventHandler("PNG:Community:peds", function()
	TriggerClientEvent("PNG:Community:peds", -1)
end)

RegisterNetEvent("PNG:Community:Deleteobject")
AddEventHandler("PNG:Community:Deleteobject", function()
	TriggerClientEvent("PNG:Community:Deleteobject", -1)
end)

RegisterNetEvent("PNG:Community:vehi2")
AddEventHandler("PNG:Community:vehi2", function()
	TriggerClientEvent("PNG:Community:vehi2", -1)
end)

TriggerEvent('es:addAdminCommand', 'dped', 2, function(source, args, user)
	TriggerEvent('DiscordBot:ToDiscord', 'danger', GetPlayerName(source), '```css\nTamami Ped Hai Spawn Shode Ra Delet Kard\n```','user', true, source, false)
	TriggerClientEvent('PNG:Community:peds', -1)
	TriggerClientEvent('esx:showNotification',-1, "~h~~y~Admin ~r~: ~w~" ..GetPlayerName(source).. " ~r~Tamami Ped Hai Spawn Shode Ra Delete Kard" )    
end)

TriggerEvent('es:addAdminCommand', 'dobject', 2, function(source, args, user)
	TriggerEvent('DiscordBot:ToDiscord', 'danger', GetPlayerName(source), '```css\nTamami Object Hai Spawn Shode Ra Delet Kard\n```','user', true, source, false)
	TriggerClientEvent('PNG:Community:Deleteobject', -1)
	TriggerClientEvent('esx:showNotification',-1, "~h~~y~Admin ~r~: ~w~" ..GetPlayerName(source).. " ~r~Tamami Object Hai Spawn Shode Ra Delete Kard" )   
end)