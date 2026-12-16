ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback('esx_aduty:getAdminPerm', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    cb(xPlayer.permission_level)
end)

RegisterCommand('setworld', function(source, args)
    TriggerEvent('DiscordBot:ToDiscord', 'world', GetPlayerName(source), '```css\nAz Set World Estefade Kard\n```',
        'user', true, source, false)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= 13 then
        if args[1] ~= nil then
            if args[2] ~= nil then
                local target = tonumber(args[1])
                local w = tonumber(args[2])
                if target and w and GetPlayerName(target) then
                    SetPlayerRoutingBucket(target, w)
                    SetRoutingBucketEntityLockdownMode(w, 'inactive')
                    TriggerClientEvent('esx:showNotification', source,
                        "~w~~h~Shoma ~b~World ~o~" ..
                        GetPlayerName(target) .. " ~w~Ra Be ~p~" .. args[2] .. "~w~ Taghir Dadid")
                    TriggerClientEvent('esx:showNotification', target,
                        "~h~World Shoma Be ~o~" .. args[2] .. "~w~ Taghir Kard")
                end
            end
        end
    end
end)

RegisterCommand('setworldall', function(source, args)
    TriggerEvent('DiscordBot:ToDiscord', 'world', GetPlayerName(source), '```css\nAz Set World All Estefade Kard\n```',
        'user', true, source, false)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= 9 then
        if args[1] ~= nil then
            local w = tonumber(args[1])
            for _, playerId in ipairs(GetPlayers()) do
                SetPlayerRoutingBucket(playerId, w)
                SetRoutingBucketEntityLockdownMode(w, 'inactive')
            end
        end
    end
end)

RegisterCommand('pm', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if tonumber(xPlayer.permission_level) > 1 then
        if args[1] then
            local message = table.concat(args, " ", 2)
            TriggerClientEvent('esx:showNotification', args[1],
                "~h~Admin ~r~> ~b~" .. GetPlayerName(source) .. " ~r~:~b~ " .. message)
            TriggerClientEvent('esx:showNotification', source,
                "~h~Be ~r~>~b~ " .. GetPlayerName(args[1]) .. " ~r~: ~g~ " .. message)
        else
            TriggerClientEvent('esx:showNotification', source, "~h~/pm~b~ ID ~r~- Text")
        end
    else
        TriggerClientEvent('esx:showNotification', source, "~h~~r~Shoma Admin Nistid!")
    end
end)

RegisterCommand("disbans", function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.permission_level >= 7 then
        if args[1] and args[2] then
            local family = args[1]
            local reason = table.concat(args, " ", 2)
            MySQL.Async.fetchAll('SELECT gang_name FROM gangs_data WHERE gang_name = @family',
                {
                    ['@family'] = family
                }, function(data)
                    if data[1] then
                        local xPlayers = ESX.GetPlayers()
                        for i = 1, #xPlayers, 1 do
                            local xP = ESX.GetPlayerFromId(xPlayers[i])
                            if xP.gang.name == family then
                                xP.setGang("nogang", 0)
                            end
                        end
                        MySQL.Async.execute('DELETE FROM gangs WHERE name = @family', { ['@family'] = family })
                        MySQL.Async.execute('DELETE FROM gang_grades WHERE gang_name = @family', { ['@family'] = family })
                        MySQL.Async.execute('DELETE FROM gang_account WHERE name = @family',
                            { ['@family'] = "gang_" .. string.lower(family) })
                        MySQL.Async.execute('DELETE FROM addon_inventory_items WHERE inventory_name = @family',
                            { ['@family'] = "gang_" .. string.lower(family) })
                        MySQL.Async.execute('DELETE FROM gang_account_data WHERE gang_name = @family',
                            { ['@family'] = "gang_" .. string.lower(family) })
                        MySQL.Async.execute('DELETE FROM datastore_data WHERE name = @family',
                            { ['@family'] = "gang_" .. string.lower(family) })
                        MySQL.Async.execute('DELETE FROM datastore WHERE name = @family',
                            { ['@family'] = "gang_" .. string.lower(family) })
                        MySQL.Async.execute('DELETE FROM addon_inventory WHERE name = @family',
                            { ['@family'] = "gang_" .. string.lower(family) })
                        MySQL.Async.execute('DELETE FROM gangs_data WHERE gang_name = @family', { ['@family'] = family })
                        MySQL.Async.execute('UPDATE users SET gang = "nogang" WHERE gang = @family',
                            { ['@family'] = family })
                        TriggerClientEvent('chatMessage', -1, "[ Disband ] : ", { 255, 0, 0 },
                            " ^2Gang ^1" ..
                            family ..
                            " ^2Be Dalile ^1*" .. reason .. "* ^2Tavasote ^1" ..
                            GetPlayerName(source) .. " ^2Disband Shod.")
                    else
                        TriggerClientEvent('chatMessage', source, "[ System ] ", { 255, 0, 0 },
                            " ^0Family Mored Nazar Vojoud Nadarad!")
                    end
                end)
        else
            TriggerClientEvent('chatMessage', source, "[ System ] ", { 255, 0, 0 },
                " ^0Shoma Dar Ghesmat Dalil Chizi Vared Nakardid!")
        end
    end
end)

local jobsname = {
    ["police"] = "Police",
    ["mechanic"] = "Mechanics",
    ["ambulance"] = "Medics",
    ["fbi"] = "FBI",
    ["taxi"] = "Taxi",
    ["sheriff"] = "Sheriff"
}

RegisterCommand('flist', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    local onduties = 0
    local offduties = 0
    local total1 = 0

    if jobsname[xPlayer.job.name] then
        local job = xPlayer.job.name
        local xPlayers = ESX.GetPlayers()
        local ondutyNames = {}
        local offdutyNames = {}
        for i = 1, #xPlayers, 1 do
            local xP = ESX.GetPlayerFromId(xPlayers[i])
            if xP then
                if xP.job.name == job then
                    onduties = onduties + 1
                    table.insert(ondutyNames, string.gsub(xP.name or GetPlayerName(xPlayers[i]) or '', "_", " "))
                elseif xP.job.name == 'off' .. job then
                    offduties = offduties + 1
                    table.insert(offdutyNames, string.gsub(xP.name or GetPlayerName(xPlayers[i]) or '', "_", " "))
                end
            end
        end
        for i = 1, #ondutyNames do
            TriggerClientEvent('chat:addMessage', source,
                { color = { 255, 0, 0 }, multiline = true, args = { "^4[^2^*On-Duty^4] ^3" .. ondutyNames[i] } })
        end
        for i = 1, #offdutyNames do
            TriggerClientEvent('chat:addMessage', source,
                { color = { 255, 0, 0 }, multiline = true, args = { "^4[^2^*Off-Duty^4] ^3" .. offdutyNames[i] } })
        end
        local total1 = onduties + offduties
        TriggerClientEvent('esx:showNotification', source,
            '~h~~g~' ..
            total1 ..
            '~w~ ' ..
            jobsname[job] .. 'Online' .. '~n~On Duty: ~g~' .. onduties .. '\n~w~~n~Off Duty: ~r~' .. offduties)
    else
        TriggerClientEvent('chat:addMessage', source, "[ System ] ", { 255, 0, 0 },
            " ^0Shoma Dastresi Kafi Baraye Estefade Az In Dastor Ra Nadarid!")
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(10000)
        TriggerClientEvent('DiscordSni', -1, #GetPlayers() .. "/" .. GetConvarInt('sv_maxclients', 128))
    end
end)


ESX.RegisterServerCallback('PNG:Community:getALlAdmins', function(source, cb)
    local xPlayers = ESX.GetPlayers()
    local players  = {}
    local adminha  = 0
    for i = 1, #xPlayers, 1 do
        local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
        local vaziat = xPlayer.get('aduty')
            if tonumber(xPlayer.permission_level) >= 1 then
                local yyy
                if vaziat then
                    yyy = "OnDuty"
                else
                    yyy = "OffDuty"
                end
            adminha = adminha + 1
            table.insert(players, {
                source = xPlayer.source,
                name   = tostring(GetPlayerName(xPlayers[i])),
                perm   = tonumber(xPlayer.permission_level),
                vaziat = yyy
            })
        end
    end
    cb(players, adminha)
end)















