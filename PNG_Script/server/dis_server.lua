ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterCommand("f", function(source, args)
        local xPlayer = ESX.GetPlayerFromId(source)
        if xPlayer.job.name == "police"  or xPlayer.job.name == "sheriff" or xPlayer.job.name == "fbi"  or xPlayer.job.name == "dadgostari" or  xPlayer.job.name == "ambulance" or xPlayer.job.name == "artesh" or xPlayer.job.name == "taxi" or xPlayer.job.name == "mechanic" or xPlayer.job.name == "weazel" then
            if not args[1] then
                TriggerClientEvent('esx:showNotification', source, " ~h~~r~Shoma Nemitavanid Payam Khali Befrestid!")
                return
            end

            if xPlayer.job.grade >= 0 then
                local name = string.gsub(xPlayer.name, "_", " ")
                local job = xPlayer.job.name
                local jobGrade = xPlayer.job.grade_label
                local message = table.concat(args, " ", 1)
    
                TriggerClientEvent("sendProximityMessageradio",-1, source, "^4[^2^*Job Chat^4] ^3" .. name.." ^8^*: ^r", "^0^* " .. message , false)
    
                local xPlayers = ESX.GetPlayers()
	                for i=1, #xPlayers do
                    local tplayer = ESX.GetPlayerFromId(xPlayers[i])
                    if tplayer.job.name == job then
                        TriggerClientEvent('chat:addMessage', tplayer.source, {
                            template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#4bd4b280, #4bd4b280); border-radius: 12px; border:"> <i class="fas fa-broadcast-tower"></i> JobChat:<br>  {0}</div>',
                            args = { " ^1[ ^4".. jobGrade .. " ^1] ^0: ^1[^6" .. name.."^1 ]^4 -->\n^8 (( ^0" .. "  " .. message .. " ^8))"}
                        })
                    end
                end
            else
                TriggerClientEvent('esx:showNotification', source, " ~h~~r~Shoma Dastresi Kafi Baraye Estefade Az In Dastor Ra Nadarid!")
            end

        else
            TriggerClientEvent('esx:showNotification', source, " ~h~~r~Shoma Ozv Hich Organ Dolati Nistid!")
        end
end, false)


function TableLength(table)
    local count = 0
    for _ in pairs(table) do
        count = count + 1
    end
    return count
end