










resource_manifest_version '44febabe-d386-4d18-afbe-5e627f4af937'

game 'gta5'

fx_version 'adamant'

server_scripts {
	'@mysql-async/lib/MySQL.lua',
	'@essentialmode/locale.lua',
	'locales/en.lua',
	'locales/sv.lua',
	'config.lua',
	'server/*.lua',
	'command/server.lua',
	'autorules/config.lua',
}

client_scripts {
	'@essentialmode/locale.lua',
	'locales/en.lua',
	'locales/sv.lua',
	'config.lua',
	'client/*.lua',
	'DrawMarker/*.*',
	'vehcontrol/vehcontrol_client.lua',
	'autorules/client.lua',
	'autorules/config.lua',
	'command/client.lua',
	'command/entityiter.lua'
}


ui_page "vehcontrol/html/vehui.html"

files {
  "vehcontrol/html/*.html",
  "vehcontrol/html/*.css",
  "vehcontrol/html/img/*.png",

}
