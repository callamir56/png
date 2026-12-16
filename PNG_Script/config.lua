Config        = {}
Config.Locale = 'en'

cfg = {
	deformationMultiplier = -1,					
	deformationExponent = 0.4,					
	collisionDamageExponent = 0.6,				

	damageFactorEngine = 3.0,					
	damageFactorBody = 4.0,					
	damageFactorPetrolTank = 40.0,				
	engineDamageExponent = 0.6,					
	weaponsDamageMultiplier = 0.01,				
	degradingHealthSpeedFactor = 10,			
	cascadingFailureSpeedFactor = 8.0,			
	degradingFailureThreshold = 800.0,			
	cascadingFailureThreshold = 360.0,			
	engineSafeGuard = 100.0,					
	torqueMultiplierEnabled = true,				
	limpMode = false,							
	limpModeMultiplier = 0.15,					
	preventVehicleFlip = true,					
	sundayDriver = false,						
	sundayDriverAcceleratorCurve = 7.5,			
	sundayDriverBrakeCurve = 5.0,				
	displayBlips = false,						
	compatibilityMode = false,					
	randomTireBurstInterval = 0,				


	classDamageMultiplier = {
		[0] = 	0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.05,		
				0.7,		
				0.25,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.3,		
				0.25,		
				0.25,		
				0.25,		
				0.3			
	}
}


repairCfg = {
	mechanics = {

	},

	fixMessages = {
		"Mashin Shoma Kami Tamir Shod",
	},
	fixMessageCount = 1,

	noFixMessages = {
		"Motor Mashin Shoma Salem Ast",
		"Mashin Shoma Salem Ast"
	},
	noFixMessageCount = 2
}

RepairEveryoneWhitelisted = true
RepairWhitelist =
{
    "steam:11000014ad6e3b5", 
    "steam:1100001367bef6d",
}



