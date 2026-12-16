local ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('Scream')
AddEventHandler('Scream', function(data)
    local source = source
    TriggerClientEvent("sendProximityMessageS", -1, source, GetPlayerName(source), data)
end)

RegisterServerEvent('mpCommand')
AddEventHandler('mpCommand', function(data)
    local source = source
    TriggerClientEvent("sendProximityMessageMP", -1, source, data)
end)

RegisterCommand("ooc", function(source, args)
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if args[1] then
        TriggerClientEvent("sendProximityMessage", -1, source, GetPlayerName(source), table.concat(args," "))
    else
        xPlayer.showNotification('~r~~h~Shoma Hadeaghal bayad yek kalame type konid.')
    end
end)
RegisterCommand('g' , function(source,args)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local Args = table.concat(args," ")
    local gang = xPlayer.gang.name 
    local xPlayers = ESX.GetPlayers()
    local Name = GetPlayerName(_source)
    if gang ~= nil then 
        for i=1,#xPlayers, 1 do
            local xPlayer2 = ESX.GetPlayerFromId(xPlayers[i])
            if  xPlayer2.gang.name == gang and xPlayer2.gang.name ~= 'nogang' then 
            TriggerClientEvent('chat:addMessage', xPlayers[i], {
                template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#ffae00, #916300); border-radius: 15px;"><i class="fas fa-exclamation-triangle"></i>Gang Chat <br>  {1}</div>',
                args = { GetPlayerName(source), '^0(^5' .. GetPlayerName(source) .. '^0) : ^2 '..Args }
            })
            end
        end
    else
        TriggerClientEvent('chatMessage', _source, "[Gang_System]",{250.139,55}," Shoma Ozv Hich Gangi Nistid.")
    end
    end)
































RegisterCommand('gannounce', function(source, args)
    if ESX.GetPlayerFromId(source).gang.grade < 5 then
        TriggerClientEvent('esx:showNotification', source,  "~h~~r~Shoma Kingpin Hich Gangi Nistid.")
        return
    end
    local Koon = ESX.GetPlayers()
    for k, v in ipairs(Koon) do 
        local xP = ESX.GetPlayerFromId(v)
        if xP.gang.name == ESX.GetPlayerFromId(source).gang.name then
            TriggerClientEvent('chat:addMessage', xP.source, {
                template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#ff0062, #810032); border-radius: 15px;"><i class="fas fa-exclamation-triangle"></i>Gang Announce <br>  {1}</div>',
                args = { GetPlayerName(source), '^0(^5' .. GetPlayerName(source) .. '^0) : ^2 '..args[1] }
            })
        end
    end
end)

RegisterCommand("dep", function(source, args)
	local xPlayer = ESX.GetPlayerFromId(source)
	if xPlayer.job.name == "police"  or xPlayer.job.name == "ambulance" or xPlayer.job.name == "fbi" or xPlayer.job.name == "artesh" or xPlayer.job.name == "sheriff" or xPlayer.job.name == "dadgostari" then
		if not args[1] then
			TriggerClientEvent('esx:showNotification' , source, "~h~~r~Shoma Nemitavanid Payam Khali Befrestid!")
			return
		end
		local name = string.gsub(xPlayer.name, "_", " ")
		local job  = string.upper(xPlayer.job.name)
		local message = table.concat(args, " ", 1)
		local xPlayers = ESX.GetPlayers()
		for i=1, #xPlayers do
			local tplayer = ESX.GetPlayerFromId(xPlayers[i])
			if tplayer.job.name == "police" or tplayer.job.name == "ambulance" or tplayer.job.name == "fbi" or tplayer.job.name == "artesh" or tplayer.job.name == "mechanic" or tplayer.job.name == "sheriff" or tplayer.job.name == "dadgostari"   then
				TriggerClientEvent('chat:addMessage', tplayer.source, {
					template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#0099ff, #005791); border-radius: 12px; border:"> <i class="fas fa-satellite-dish"> </i>Department <br>  {0}</div>',
					args = { "[ ^5".. job .. "^1 ] - ^0[ ^1" .. name.."^0 ]^9 : ^r" .. "^5((^0 " .. message .. " ^5))" }
				})
			end
		end
	else
		TriggerClientEvent('esx:showNotification' , source, "~h~~r~Shoma Ozv Hich Organ Dolati Nistid!")
	end
end, false)

RegisterCommand('flist', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    local onduties = 0
    local offduties = 0
    local total1 = 0
    if xPlayer.job.name == "police" or xPlayer.job.name == "fbi"  or xPlayer.job.name == "ambulance" or xPlayer.job.name == "sheriff"  or xPlayer.job.name == "mechanic" then
        local job = xPlayer.job.name
        local xPlayers = ESX.GetPlayers()
        for i=1, #xPlayers, 1 do
            xPlayer = ESX.GetPlayerFromId(xPlayers[i])
            if xPlayer.job.name == job then
                onduties = onduties + 1
            elseif xPlayer.job.name == 'off' .. job then
                offduties = offduties + 1
            end
        end
        total1 = onduties + offduties
        TriggerClientEvent('esx:showNotification', source, '~h~~g~' .. total1 .. '~w~ '.. xPlayer.job.name .. ' Online' .. '~n~On Duty: ~g~' .. onduties .. '~w~~n~Off Duty: ~r~' .. offduties)   
    else
        TriggerClientEvent('chatMessage', source, "[ System ] ", {255, 0, 0}, " ^0Shoma dastresi kafi baraye estefade az in dastor ra nadarid!")
    end
end)

RegisterCommand('f', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.job.name == "police" or xPlayer.job.name == "offpolice" or xPlayer.job.name == "fbi" or xPlayer.job.name == "sheriff" or xPlayer.job.name == "offsheriff" or xPlayer.job.name == "ambulance" or xPlayer.job.name == "offambulance" or xPlayer.job.name == "mechanic" or xPlayer.job.name == "offmechanic"  or xPlayer.job.name == "taxi" or xPlayer.job.name == "offtaxi" then
        if not args[1] then
            return
        end
        local dutytext = nil
        local job = xPlayer.job.name
        local jobGrade = xPlayer.job.grade_label
        local name = GetPlayerName(source)
        local message = table.concat(args, " ")
        

        if xPlayer.job.name == "police" or xPlayer.job.name == "fbi"   or xPlayer.job.name == "ambulance" or xPlayer.job.name == "mechanic"  or xPlayer.job.name == "taxi" or xPlayer.job.name == "sheriff" then
            dutytext = "^4[^2^On-Duty ^4| ^1^"
        elseif xPlayer.job.name == "offpolice" or xPlayer.job.name == "offambulance" or xPlayer.job.name == "offmechanic" or xPlayer.job.name == "offtaxi" or xPlayer.job.name == "offsheriff" then
            dutytext = "^4[^2^Off-Duty ^4| ^1^"
        elseif xPlayer.job.name == "sheriff" then
            dutytext = "^4[^2^Suspended ^4| ^1^"
        end
        local xPlayers = ESX.GetPlayers()
        for i=1, #xPlayers do
            local tplayer = ESX.GetPlayerFromId(xPlayers[i])
            if tplayer.job.name == job or tplayer.job.name == "off" .. job then
                TriggerClientEvent('chat:addMessage', xPlayers[i], {
                    template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#00ffaa, #007a52); border-radius: 12px; border:"> <i class="fas fa-broadcast-tower"></i>JobChat:<br>  {0}</div>',
                    args = {  dutytext .. " ^1[ ^4".. jobGrade .. " ^1] ^0: ^1[^6" .. name.."^1 ]^4 -->\n^8 (( ^0" .. "  " .. message .. " ^8))"}
                })
            end
        end
    else
        TriggerClientEvent('chatMessage', source, "[ System ] ", {255, 0, 0}, " ^0Shoma dastresi kafi baraye estefade az in dastor ra nadarid!")
    end
end)

ESX.RegisterServerCallback('getadminsinfo', function(source, cb)
    local xPlayers = ESX.GetPlayers()
    local players  = {}
    local adminha = 0
    for i=1, #xPlayers, 1 do
        local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
        local vaziat = xPlayer.get('admin')
        if tonumber(xPlayer.permission_level) >= 1 then
            if vaziat then
                yyy = "OnDuty"
            else
                yyy = "OffDuty"
            end
            adminha = adminha + 1
            table.insert(players, {
                source     = xPlayer.source,
                name       = tostring(GetPlayerName(xPlayers[i])),
                perm        = tonumber(xPlayer.permission_level),
                vaziat = yyy
            })
        end
    end
    cb(players,adminha)
end)


ESX.RegisterServerCallback("GetGangMembers", function(source, cb)
    Gangs = {}
    local xPlayer = ESX.GetPlayerFromId(source)
    local xPlayers = ESX.GetPlayers()
    for k, v in ipairs(xPlayers) do
        local xP = ESX.GetPlayerFromId(v)
        if xP.gang.name == xPlayer.gang.name then
            table.insert(Gangs, xP)
        end
    end
    if xPlayer.gang.name == 'nogang' then
        cb(false, Gangs, #Gangs, xPlayer.gang.name)
    else
        cb(true, Gangs, #Gangs, xPlayer.gang.name)
    end
end)