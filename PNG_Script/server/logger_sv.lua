local logs = ""
local communityname = "PNG_Community Log"
local communtiylogo = "" 

AddEventHandler('playerConnecting', function()
local name = GetPlayerName(source)
local ip = GetPlayerEndpoint(source)
local ping = GetPlayerPing(source)
local steamhex = (GetPlayerIdentifiers(source) or {})[1] or 'Not Connected'

local discord = ""

for k,v in pairs(GetPlayerIdentifiers(source)) do
    if string.sub(v, 1, string.len("discord:")) == "discord:" then
        number = string.match(v ,"%d+")
        discord = number
    end
end

local connect = {
        {
            ["color"] = "8663711",
            ["title"] = "Player Connected to Server #1",
            ["description"] = "Player: **"..name.."**\nIP: **"..ip.."**\n Steam Hex: **"..steamhex.. "**\n Discord: **<@"..discord..">**",
	        ["footer"] = {
                ["text"] = communityname,
                ["icon_url"] = communtiylogo,
            },
        }
    }

if logs ~= '' then PerformHttpRequest(logs, function(err, text, headers) end, 'POST', json.encode({username = communityname, embeds = connect}), { ['Content-Type'] = 'application/json' }) end
end)

AddEventHandler('playerDropped', function(reason)
local PlayerIDD = source
local name = GetPlayerName(source)
local ip = GetPlayerEndpoint(source)
local ping = GetPlayerPing(source)
local steamhex = (GetPlayerIdentifiers(source) or {})[1] or 'Not Connected'

local discord = ""

for k,v in pairs(GetPlayerIdentifiers(source)) do
    if string.sub(v, 1, string.len("discord:")) == "discord:" then
        number = string.match(v ,"%d+")
        discord = number
    end
end

local name2 =  GetPlayerName(source)
if name2 ~= nil then
    TriggerClientEvent("sendProximityMessageMe", -1, source, "^0[ ^1AntiCL^0 ] ^0" .. name2, " ^1Dalil ^0: ^1 " .. reason)
end

local disconnect = {
        {
            ["color"] = "8663711",
            ["title"] = "Player Disconnected from Server #1",
            ["description"] = "Server ID : **" .. PlayerIDD .. "** \nPlayer: **"..name.."** \nReason: **"..reason.."**\nIP: **"..ip.."**\n Steam Hex: **"..(steamhex or "Not Connected").. "**\n Discord: **<@"..discord..">**",
	        ["footer"] = {
                ["text"] = communityname,
                ["icon_url"] = communtiylogo,
            },
        }
    }

    if logs ~= '' then PerformHttpRequest(logs, function(err, text, headers) end, 'POST', json.encode({username = communityname, embeds = disconnect}), { ['Content-Type'] = 'application/json' }) end
end)