function AddTextEntry(key, value)
  Citizen.InvokeNative(GetHashKey("ADD_TEXT_ENTRY"), key, value)
end

local id = PlayerId()
local serverID = GetPlayerServerId(PlayerId())
players = {}
for i = 0, 255 do
  if NetworkIsPlayerActive(i) then
    table.insert(players, i)
  end
end

Citizen.CreateThread(function()
  AddTextEntry('FE_THDR_GTAO', '~r~PNG_ESS RP')
  AddTextEntry('PM_SCR_MAP', '~r~MAP')
  AddTextEntry('PM_SCR_GAM', '~r~GAME')
  AddTextEntry('PM_PANE_LEAVE', '~r~Disconnect')
  AddTextEntry('PM_PANE_QUIT', '~r~Exit')
  AddTextEntry('PM_SCR_INF', '~r~INFO')
  AddTextEntry('PM_SCR_STA', '~r~STATS')
  AddTextEntry('PM_SCR_SET', '~r~SETTINGS')
  AddTextEntry('PM_SCR_GAL', '~r~GALLERY')
  AddTextEntry('PM_SCR_RPL', '~r~PNG_ESS RP')
end)
