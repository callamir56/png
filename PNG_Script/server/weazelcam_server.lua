ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterCommand("cam", function(source, args, raw)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.job.name == "weazel" then
	  TriggerClientEvent("Cam:ToggleCam", source)
	else
	  SendMessage(source, "Shoma Dastresi Kafi Barai Estefade Az In Qabliat Ra Nadarid")
	end
end)
  
RegisterCommand("bmic", function(source, args, raw)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.job.name == "weazel" then
		TriggerClientEvent("Mic:ToggleBMic", source)
	else
		SendMessage(source, "Shoma Dastresi Kafi Barai Estefade Az In Qabliat Ra Nadarid")
	end
end)
  
RegisterCommand("mic", function(source, args, raw)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.job.name == "weazel" then
		TriggerClientEvent("Mic:ToggleMic", source)
	else
		SendMessage(source, "Shoma Dastresi Kafi Barai Estefade Az In Qabliat Ra Nadarid")
	end
end)

function SendMessage(target, message)
    TriggerClientEvent('esx:showNotification', target , message)
end