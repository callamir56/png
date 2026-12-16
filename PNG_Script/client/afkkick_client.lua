ESX = nil
Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Wait(0)
	end
end)



Citizen.CreateThread(function()
	StartAudioScene("CHARACTER_CHANGE_IN_SKY_SCENE") 
	StartAudioScene("DLC_MPHEIST_TRANSITION_TO_APT_FADE_IN_RADIO_SCENE") 
end)

Citizen.CreateThread(function()
	while true do
	  Wait(10)
	  DisableControlAction(0,44,true) 
	end
end)
  
Citizen.CreateThread(function()
	for i = 1, 15 do
		EnableDispatchService(i, false)
	end
end)

Citizen.CreateThread(function()
	while true do
		Wait(10)
		DisablePlayerVehicleRewards(PlayerId())
		DisplayCash(false)
		DisplayAreaName(false)
		HideHudComponentThisFrame(9) 
		HideHudComponentThisFrame(7) 
	end
end)

RegisterCommand('admins',function(source)
	ESX.TriggerServerCallback('PNG:Community:getALlAdmins', function(info,cc)
	local elements = {}
		for i=1, #info, 1 do
				table.insert(elements, {
					label = "Admin Ba Perm [ "..info[i].perm.." ] Be Esm ["..info[i].name.."] ID [ "..info[i].source.." ] Vaziat :  "..info[i].vaziat
				})
		end
    ESX.UI.Menu.CloseAll()
    ESX.UI.Menu.Open(
      'default', GetCurrentResourceName(), 'test',
      {
        title    = 'Admin Haye Online [ '..cc..' ] Nafar',
        align    = 'center',
        elements = elements
        },
            function(data2, menu2)  
            end,
      function(data2, menu2)
        menu2.close()
      end
    )
	end)
end)