local ESX = nil
local PlayerData = {}
Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Wait(0)
	end
  while ESX.GetPlayerData().job == nil do 
    Wait(100)
  end
  PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	PlayerData.job = job
end)

RegisterNetEvent('sendProximityMessage')
AddEventHandler('sendProximityMessage', function(id, name, message)
  if not ESX then return end
  if ESX.Game.DoesPlayerExistInArea(id) then
    local pid = GetPlayerFromServerId(id)
    if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(pid)), true) < 19.999 then
      TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#cacaca, #747474); border-radius: 10px;"><i class="fa fa-volume-up"></i> {0}:<br> {1}</div>',

        args = { name, message }
      })
    end
  end
end)

RegisterNetEvent('sendProximityMessageMe')
AddEventHandler('sendProximityMessageMe', function(id, name, message)
  if not ESX then return end
  if ESX.Game.DoesPlayerExistInArea(id) then
    local pid = GetPlayerFromServerId(id)
    if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(pid)), true) < 19.999 then
      TriggerEvent('chat:addMessage', {
        color = {255, 0, 0},
        multiline = true,
        args = {name..": ", message}
      })
    end
  end
end)

RegisterCommand('s', function(source, args)
  local player = PlayerPedId()
  if args[1] then
    TriggerServerEvent('DiscordBot:ToDiscord', 'slog', 'Chat Log', '```css\n('..GetPlayerServerId(PlayerId())..') ['..GetPlayerName(PlayerId())..']: /s '..table.concat(args," ")..'\n```', 'user', GetPlayerServerId(PlayerId()), true, false)
    TriggerServerEvent('Scream', table.concat(args," "))
  else
    ESX.ShowNotification('~r~~h~Shoma Hadeaghal Bayad Yek Kalame Type Konid.')
  end
end, false)

RegisterNetEvent('sendProximityMessageS')
AddEventHandler('sendProximityMessageS', function(id, name, message)
  if not ESX then return end
  if ESX.Game.DoesPlayerExistInArea(id) then
    local pid = GetPlayerFromServerId(id)
    if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(pid)), true) < 70.0 then
      TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#ff0000, #8a0000); border-radius: 10px;;"><i class="fa fa-volume-up"></i> {0} Faryad Mizane:<br>  {1}</div>',
        args = { name, message}
      })
    end
  end
end)

RegisterCommand('mp', function(source, args)
  local player = PlayerPedId()
  if PlayerData.job and (PlayerData.job.name == "police" or PlayerData.job.name == "sheriff" or PlayerData.job.name == "fbi") then
    if args[1] then
      TriggerServerEvent('DiscordBot:ToDiscord', 'mplog', 'Chat Log', '```css\n('..GetPlayerServerId(PlayerId())..') ['..GetPlayerName(PlayerId())..']: /mp '..table.concat(args," ")..'\n```', 'user', GetPlayerServerId(PlayerId()), true, false)
      TriggerServerEvent('mpCommand', table.concat(args," "))
    else
      ESX.ShowNotification('~r~~h~Shoma Hadeaghal Bayad Yek Kalame Type Konid.')
    end
  else
    ESX.ShowNotification('~r~~h~Shoma Jozv Organe Haye Hefazati Nistid!')
  end
end, false)

RegisterCommand('police', function(source, args)
  local player = PlayerPedId()
  if PlayerData.job.name == "police" then 
    if args[1] then
      TriggerServerEvent('DiscordBot:ToDiscord', 'mplog', 'Chat Log', '```css\n('..GetPlayerServerId(PlayerId())..') ['..GetPlayerName(PlayerId())..']: /mp '..table.concat(args," ")..'\n```', 'user', GetPlayerServerId(PlayerId()), true, false)
      TriggerServerEvent('mpCommand', table.concat(args," "))
    else
      ESX.ShowNotification('~r~~h~Shoma Hadeaghal Bayad Yek Kalame Type Konid.')
    end
  else
    ESX.ShowNotification('~r~~h~Shoma Jozv Organe Haye Hefazati Nistid!')
  end
end, false)

RegisterNetEvent('sendProximityMessageMP')
AddEventHandler('sendProximityMessageMP', function(id, message)
  if not ESX then return end
  if ESX.Game.DoesPlayerExistInArea(id) then
    local pid = GetPlayerFromServerId(id)
    if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(pid)), false) < 85.0 then
      TriggerEvent('chat:addMessage', {
        template = '<div style="padding: 0.5vw; margin: 0.5vw; background: linear-gradient(-90deg,#818181, #4d4d4d); border-radius: 12px;"><i class="fas fa-jedi"></i> Force Speaks :<br>  {1}</div>',
        args = { GetPlayerName(PlayerId()), message}
      })
    end
  end
end)

RegisterCommand('ganglist',function(source)
  ESX.TriggerServerCallback('GetGangMembers', function(a, info, cc, ngang)
      if a then
          local elements = {}
          for i=1, #info, 1 do
              table.insert(elements, {
              label = info[i].name.."("..info[i].source..")"})
          end
          ESX.UI.Menu.CloseAll()
          ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'test',
          {
              title = 'Afrade Online [ '..ngang..' ]  : ('..cc..') Nafar',
              align    = 'center',
              elements = elements
          },function(data2, menu2)
          end,
          function(data2, menu2) 
              menu2.close() 
          end)
      else
          ESX.ShowNotification("~h~~r~Shoma Dar Gangi Hozur Nadarid.")
      end
  end)
end)