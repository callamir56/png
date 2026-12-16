ESX = nil

local tints = {
	["tintgreen"] =  1,
	["tintgold"] =  2,
	["tintpink"] =  3,
	["tintcream"] =  4,
	["tintblack"] =  5,
	["tintorange"] =  6,
	["tintplat"] =  7,
}

local translate = {
  ['clip_extended'] = { name = 'eclip', label = "Kheshab Extended" },
  ['clip_box'] = { name = 'dclip', label = "Jabe Kheshab" },
  ['suppressor'] = { name = 'silencer', label = "Silencer" },
  ['flashlight'] = { name = 'flashlight', label = "Flashlight" },
  ['grip'] = { name = 'grip', label = "Grip" },
  ['clip_drum'] = { name = 'dclip', label = "Kheshab Drum"}
}

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)


ESX.RegisterUsableItem('lotteryticket', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('lotteryticket', 1)
	local reward = math.random(750,1400)
	xPlayer.addMoney(reward)
	TriggerClientEvent('chatMessage', source, "[ System ] ", {255, 0, 0}, " ^0Shoma Yek Blit Bakht Azmayi Baz Kardid Va ^2" .. reward .. "$ ^0 Bordid")
end)


ESX.RegisterUsableItem('chips', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('chips', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 10000)
	TriggerClientEvent('esx_basicneeds:onEat', source, "prop_ld_snack_01")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Chips ~w~Khordid")

end)	

ESX.RegisterUsableItem('cheesebows', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('cheesebows', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 40000)
	TriggerClientEvent('esx_basicneeds:onEat', source, "prop_food_bs_burger2")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Snack ~w~Khordid")

end)	
ESX.RegisterUsableItem('armor', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	xPlayer.removeInventoryItem('armor', 1)
    TriggerClientEvent('ArmorItem', source)

end)

ESX.RegisterUsableItem('marabou', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('marabou', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 10000)
	TriggerClientEvent('esx_basicneeds:onEat', source, "prop_choc_ego")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Shokolat ~w~Khordid")

end)	

ESX.RegisterUsableItem('fanta', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('fanta', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 100000)
	TriggerClientEvent('esx_basicneeds:onDrink', source, "ng_proc_sodacan_01b")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Fanta ~w~Khordid")

end)



ESX.RegisterUsableItem('cocacola', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('cocacola', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 150000)
	TriggerClientEvent('esx_basicneeds:onDrink', source, "ng_proc_sodacan_01b")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~cocacola ~w~Khordid")

end)

ESX.RegisterUsableItem('loka', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('loka', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 160000)
	TriggerClientEvent('esx_basicneeds:onDrink', source)
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Abmive ~w~Khordid")

end)

ESX.RegisterUsableItem('energy_drink', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('energy_drink', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 800000)
	TriggerClientEvent('esx_basicneeds:onDrink', source)
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Abmive ~w~Khordid")

end)



ESX.RegisterUsableItem('pizza', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('pizza', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 800000)
	TriggerClientEvent('esx_basicneeds:onEat', source)
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Pitza ~w~Khordid")

end)

ESX.RegisterUsableItem('burger', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('burger', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 90000)
	TriggerClientEvent('esx_basicneeds:onEat', source)
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Burger ~w~Khordid")

end)

ESX.RegisterUsableItem('macka', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('macka', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 70000)
	TriggerClientEvent('esx_basicneeds:onEat', source, "prop_ld_snack_01")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Pasta ~w~Khordid")

end)






ESX.RegisterUsableItem('soda', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('soda', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 150000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "soda")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Noshabe ~w~Khordid")
	
end)

ESX.RegisterUsableItem('coffee', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('coffee', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 150000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "coffee")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Coffee ~w~Khordid")
	
end)

ESX.RegisterUsableItem('tea', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('tea', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 150000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "tea")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Chaee ~w~Khordid")
	
end)

ESX.RegisterUsableItem('donut', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('donut', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 60000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "donut")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Donut ~w~Khordid")
	
end)

ESX.RegisterUsableItem('whiskey', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('whiskey', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 200000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "whiskey")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Whiskey ~w~Khordid")
	
end)

ESX.RegisterUsableItem('wine', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('wine', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 200000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "wine")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Sharab ~w~Khordid")
	
end)

ESX.RegisterUsableItem('beer', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('beer', 1)

	TriggerClientEvent('esx_status:add', source, 'thirst', 200000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "beer")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Abjoo ~w~Khordid")
	
end)

ESX.RegisterUsableItem('sandwich', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	xPlayer.removeInventoryItem('sandwich', 1)

	TriggerClientEvent('esx_status:add', source, 'hunger', 100000)
	TriggerClientEvent('esx_basicneeds:playAnim', source, "sandwich")
	TriggerClientEvent('esx:showNotification', source, "Shoma Yek ~g~Sandwich ~w~Khordid")
	
end)

ESX.RegisterUsableItem('cigar', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
	local lighter = xPlayer.getInventoryItem('lighter')

	if lighter.count > 0 then

		xPlayer.removeInventoryItem('cigar', 1)
		TriggerClientEvent('esx_basicneeds:playAnim', source, "smoke")
		TriggerClientEvent('esx:showNotification', source, ('~g~Shoma Shoro Be Keshidan Cigar Kardid'))

	else

		TriggerClientEvent('chatMessage', source, "[ System ] ", {255, 0, 0}, " ^0Shoma Baraye Etefade Az Cigar Niaz Be Fandak Darid!")

	end
		
end)

for k,v in pairs(tints) do
	ESX.RegisterUsableItem(k, function(source)
		local xPlayer = ESX.GetPlayerFromId(source)
		local item = xPlayer.getInventoryItem(k)
	
		TriggerClientEvent('esx_customItems:useTint', source, {color = v, name = k, label = item.label})
			
	end)
end

RegisterServerEvent('esx_customItems:remove')
AddEventHandler('esx_customItems:remove', function(itemName)
	local xPlayer = ESX.GetPlayerFromId(source)
	xPlayer.removeInventoryItem(itemName, 1)
end)

RegisterServerEvent('esx_customItems:addComponent')
AddEventHandler('esx_customItems:addComponent', function(component)
	local xPlayer = ESX.GetPlayerFromId(source)
	local item = xPlayer.getInventoryItem(component.item)
	if item.count > 0 then
		if xPlayer.hasWeapon(component.weapon) then
			if not xPlayer.hasWeaponComponent(component.weapon, component.id) then

				xPlayer.removeInventoryItem(component.item, 1)
				xPlayer.addWeaponComponent(component.weapon, component.id)
				TriggerClientEvent('esx:showNotification', source, "~h~Shoma Ba Movafaghiat ~g~1x " .. item.label .. "~w~ Estefade Kardid.")
				
			else
				TriggerClientEvent('esx:showNotification', source, "~h~Aslahe Shoma Dar Hale Hazer In Component Ra Darad!")
			end
		else
			TriggerClientEvent('esx:showNotification', source, "~h~Shoma Aslahe Mored Nazar Ra Baraye Estefade Kardan Component Nadarid!")
		end	
	else
		TriggerClientEvent('esx:showNotification', source, "~h~Shoma ~g~" .. item.label .. "~w~ Kafi Baraye Estefade Kardan Nadarid!")
	end
end)

RegisterServerEvent('esx_customItems:removeComponent')
AddEventHandler('esx_customItems:removeComponent', function(component, all)
	local xPlayer = ESX.GetPlayerFromId(source)

	if all then

		local weapon = xPlayer.hasWeapon(component)
		if weapon and weapon.components and next(weapon.components) ~= nil then

			for k,v in pairs(weapon.components) do
				if v ~= "clip_default" and translate[v] then
					xPlayer.removeWeaponComponent(component, v)
					xPlayer.addInventoryItem(translate[v].name, 1)
					TriggerClientEvent('esx:showNotification', source, "~h~Shoma Ba Movafaghiat ~g~1x " .. translate[v].label .. "~w~ Az Aslahe Khod Joda Kardid.")
				end
			end

		else
			TriggerClientEvent('esx:showNotification', source, "~h~Aslahe Mored Nazar Shoma Hich Componenti Nadarad!")
		end
	
	else
		local item = xPlayer.getInventoryItem(component.item)
		if xPlayer.hasWeapon(component.weapon) then
			if xPlayer.hasWeaponComponent(component.weapon, component.id) then

				xPlayer.removeWeaponComponent(component.weapon, component.id)
				xPlayer.addInventoryItem(component.item, 1)
				TriggerClientEvent('esx:showNotification', source, "~h~Shoma Ba Movafaghiat ~g~1x " .. item.label .. "~w~ Az Aslahe Khod Joda Kardid.")

			else
				TriggerClientEvent('esx:showNotification', source, "~h~Aslahe Shoma Component ~g~" .. item.label .. "~w~ Ra Nadarad!")
			end
		else
			TriggerClientEvent('esx:showNotification', source, "~h~Aslahe Mored Nazar Ra Baraye Joda Kardan Component Nadarid!")
		end
	end	

end)


ESX.RegisterUsableItem('clip', function(source)
	TriggerClientEvent('esx_customItems:useClipcli', source)
end)

ESX.RegisterUsableItem('eclip', function(source)
	TriggerClientEvent('esx_customItems:useExtendedMagazine', source)
end)

ESX.RegisterUsableItem('dclip', function(source)
	TriggerClientEvent('esx_customItems:useDrumMagazine', source)
end)

ESX.RegisterUsableItem('silencer', function(source)
    TriggerClientEvent('esx_customItems:useSilencer', source)
end)

ESX.RegisterUsableItem('flashlight', function(source)
    TriggerClientEvent('esx_customItems:useFlashlight', source)
end)

ESX.RegisterUsableItem('grip', function(source)
    TriggerClientEvent('esx_customItems:useGrip', source)
end)

ESX.RegisterUsableItem('yusuf', function(source)
    TriggerClientEvent('esx_customItems:useYusuf', source)
end)

ESX.RegisterUsableItem('blowtorch', function(source)
    TriggerClientEvent('esx_customItems:useBlowtorch', source)
end)

ESX.RegisterUsableItem('picklock', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)

	TriggerClientEvent('Vehcontrol:HiJack', source)
end)