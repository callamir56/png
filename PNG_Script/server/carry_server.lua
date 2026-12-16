RegisterServerEvent('CarryPeople:sync')
AddEventHandler('CarryPeople:sync', function(animationLib, animationLib2, animation, animation2, distans, distans2, height, targetSrc, length, spin, controlFlagSrc, controlFlagTarget, animFlagTarget)
	local _source = source
	TriggerClientEvent('CarryPeople:syncTarget', targetSrc, _source, animationLib2, animation2, distans, distans2, height, length, spin, controlFlagTarget, animFlagTarget)
	TriggerClientEvent('CarryPeople:syncMe', _source, animationLib, animation,length,controlFlagSrc,animFlagTarget)
end)

RegisterServerEvent('CarryPeople:Accept')
AddEventHandler('CarryPeople:Accept', function(target)
	local _source = source
	TriggerClientEvent('CarryPeople:Accepted', target, _source)
	TriggerClientEvent('chatMessage', _source, "[ Carry ] ", {255, 0, 0}, " ^0Shoma Darkhast Carry ^2" .. GetPlayerName(target) .. " ^8(^0"..target.."^8) ^0Ra ^3Ghabol Kardid")
	TriggerClientEvent('chatMessage', target, "[ Carry ] ", {255, 0, 0}, " ^1" .. GetPlayerName(_source) .. " ^8(^0".._source.."^8) ^0Darkhast ^3Carry ^0Shoma Ro ^2Ghabol Kard")
end)

RegisterServerEvent('CarryPeople:ErsalDarkhast')
AddEventHandler('CarryPeople:ErsalDarkhast', function(target)
	local _source = source
	TriggerClientEvent('CarryPeople:DaryaftDarkhast', target, _source)
	TriggerClientEvent('chatMessage', _source, "[ Carry ] ", {255, 0, 0}, " ^0Darkhast Carry Baraye ^2" .. GetPlayerName(target) .. " ^8(^0"..target.."^8) ^0Ersal Shod")
	TriggerClientEvent('chatMessage', target, "[ Carry ] ", {255, 0, 0}, " ^1" .. GetPlayerName(_source) .. " ^8(^0".._source.."^8) ^0Be Shoma Darkhast ^3Carry ^0Dade Ast. Jahat Accept : ^2/acarry ".._source)
end)

RegisterServerEvent('CarryPeople:stop')
AddEventHandler('CarryPeople:stop', function(targetSrc)
	if targetSrc ~= nil then
		TriggerClientEvent('CarryPeople:cl_stop', targetSrc)
	end
end)