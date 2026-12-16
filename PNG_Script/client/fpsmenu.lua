ESX = nil
Citizen.CreateThread(function()
  while ESX == nil do
      TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
      Citizen.Wait(0)
  end
end)

RegisterCommand('fps', function()
OpenFPSMenu()
end)

function OpenFPSMenu() 
  local elements = {
        {label = 'High Perfomance Mode',        value = 'fps'},          
        {label = 'Perfomance Mode ',        value = 'fps5'},            
        {label = 'Normal',        value = 'fps2'},                                              
      }
  ESX.UI.Menu.CloseAll()
  ESX.UI.Menu.Open(
    'default', GetCurrentResourceName(), 'fps_menu',
    {
      title    = 'Boost FPS Menu',
      align    = 'left',
      elements = elements
      },
          function(data2, menu2)
            if data2.current.value == 'fps' then
              SetTimecycleModifier('yell_tunnel_nodirect')
           
           elseif data2.current.value == 'fps2' then
              SetTimecycleModifier()
              ClearTimecycleModifier()
              ClearExtraTimecycleModifier()
            elseif data2.current.value == 'fps5' then
              SetTimecycleModifier('tunnel') 
            else
            end
          end,
    function(data2, menu2)
      menu2.close()
    end
  )
end