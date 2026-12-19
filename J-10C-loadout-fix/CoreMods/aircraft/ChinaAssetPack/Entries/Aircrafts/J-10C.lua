local SENSOR_OPTICAL = 0
local SENSOR_RADAR = 1
local SENSOR_IRST = 2
local SENSOR_RWR = 3
--RADAR
local RADAR_AS = 0
local RADAR_SS = 1
local RADAR_MULTIROLE = 2
--
local ASPECT_HEAD_ON = 0
local ASPECT_TAIL_ON = 1
--
local HEMISPHERE_UPPER = 0
local HEMISPHERE_LOWER = 1
--IRST
local ENGINE_MODE_FORSAGE = 0
local ENGINE_MODE_MAXIMAL = 1
local ENGINE_MODE_MINIMAL = 2
--OPTIC
local OPTIC_SENSOR_TV = 0
local OPTIC_SENSOR_LLTV = 1
local OPTIC_SENSOR_IR = 2

local AIM_7E =
{
	category		= CAT_AIR_TO_AIR,
	name			= "PL-11A",
	displayName		= _("PL-11A Semi-Active Radar"),
	user_name		= _("PL-11A"),
	scheme			= "aa_missile_semi_active",
	class_name		= "wAmmunitionSelfHoming",
	model			= "aim-7",
	wsTypeOfWeapon 	= {wsType_Weapon,wsType_Missile,wsType_AA_Missile,WSTYPE_PLACEHOLDER},
	
	mass			= 230,
	Escort			= 1,
	Head_Type		= 6,
	sigma			= {5.6, 5, 5.6},
	H_max			= 24400.0,
	H_min			= 1.0,
	Diam			= 203.0,
	Cx_pil			= 2.21,
	D_max			= 20000.0,
	D_min			= 2000.0,
	Head_Form		= 1,
	Life_Time		= 90.0,
	Nr_max			= 30,
	v_min			= 140.0,
	v_mid			= 500.0,
	Mach_max		= 3.2,
	t_b				= 0.6,
	t_acc			= 3.3,
	t_marsh			= 11.0,
	Range_max		= 75000.0,
	H_min_t			= 15.0,
	Fi_start		= 0.4,
	Fi_rak			= 3.14152,
	Fi_excort		= 1.05,
	Fi_search		= 0.1,
	OmViz_max		= 0.35,
	exhaust			= {0.78, 0.78, 0.78, 0.3};
	X_back			= -2.0,
	Y_back			= -0.0,
	Z_back			= 0.0, -- -0.1,
	Reflection		= 0.08,
	KillDistance	= 12.0,
	M				= 230,
	
	ccm_k0 = 0.5,
	rad_correction = 0,
	--height_error_k = 110, -- если проекция скорости цели на линию визирования меньше этого значения, появляется ошибка
	--height_error_max_vel = 150, -- пропорциональный коэффициент
	--height_error_max_h = 450, -- максимальная высота, где появляется ошибка
	
	warhead		= predefined_warhead("AIM_7"),
	warhead_air = predefined_warhead("AIM_7"),
	
	shape_table_data =
	{
		{
			name  = "PL-11A";
			file  = "aim-7";
			life  = 1;
			fire  = { 0, 1};
			username = "PL-11A";
			index 	 = WSTYPE_PLACEHOLDER,
		},
	},
		
	ModelData = {   58 ,  -- model params count
					0.9 ,   -- characteristic square (характеристическая площадь)
			
					-- параметры зависимости Сx
					0.0125 , -- планка Сx0 на дозвуке ( M << 1)
					0.052 , -- высота пика волнового кризиса
					0.010 , -- крутизна фронта на подходе к волновому кризису
					0.002 , -- планка Cx0 на сверхзвуке ( M >> 1)
					0.5  , -- крутизна спада за волновым кризисом 
					1.2  , -- коэффициент отвала поляры
					
					-- параметры зависимости Cy
					2.20, -- планка Cya на дозвуке ( M << 1)
					1.05, -- планка Cya на сверхзвуке ( M >> 1)
					1.20, -- крутизна спада(фронта) за волновым кризисом  

					0.18, -- ~10 degrees Alfa_max  максимальный балансировачный угол, радианы
					0.00, --угловая скорость создаваймая моментом газовых рулей
						
					--	t_statr   t_b      t_accel  t_march   t_inertial   t_break  t_end
					-1.0,    -1.0 ,  	3.7  ,  10.8,      0.0,		   0.0,      1.0e9,           -- time interval
					 0.0,     0.0 ,   	10.4 ,  2.02,     0.0,         0.0,      0.0,           -- fuel flow rate in second kg/sec(секундный расход массы топлива кг/сек)
					 0.0,     0.0 ,   25192.0,  4140.0,   0.0,         0.0,      0.0,           -- thrust
					
					 1.0e9, -- таймер самоликвидации, сек
					 75.0, -- время работы энергосистемы
					 0.0, -- абсалютеая высота самоликвидации, м
					 1.5, -- время задержки включения управленя, сек
					 1.0e9, -- дальность до цели в момент пуска, выше которой выполняется маневр набора высоты 
					 1.0e9, -- дальность до цели на трассе, менее которой начинается завершение маневра набора высоты (длжен быть больше чем предылущий параметр) 
					 0.0,  -- синус угла возвышения траектории набора горки
					 50.0, -- продольное ускорения взведения взрывателя
					 0.0, -- модуль скорости сообщаймый катапультным устройством, вышибным зарядом и тд
					 1.19, -- характристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K0
					 1.0, -- характристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K1
					 2.0, -- характристика системы САУ-РАКЕТА,  полоса пропускания контура управления
					 -- ЗРП. Данные для рассчета дальностей пуска (индикация на прицеле)
					 14.0, -- производная дальности по скорости носителя на высоте 1км, ППС
					-21.0, -- производная дальности по скорости цели на высоте 1км, ЗПС
					-2.2, -- производная по высоте производной дальности по скорости цели, ЗПС
					 19000, -- дальность ракурс 180(навстречу) град, Н=5000м, V=900км/ч, м
					 5000.0, -- дальность ракурс 0(в догон) град, Н=5000м, V=900км/ч, м
					 27000.0, -- дальность ракурс 180(навстречу) град, Н=10000м, V=900км/ч, м
					 9000.0, -- дальность ракурс 0(в догон) град, Н=10000м, V=900км/ч, м
					 14000.0, -- дальность ракурс 180(навстречу) град, Н=1000м,  V=900км/ч, м
					 4000.0, -- дальность ракурс 0(в догон) град, Н=1000м, V=900км/ч, м
					 2500.0, -- смещение назад отнсительно нуля задней точки зоны достижимости
					 0.4, -- процент гарантированной дальности от дальности в ППС на высоте 1км
					-0.014, -- производная процента гарантированной дальности в ППС по высоте
					 0.5, -- Изменение коэффициентов наклона кривой в верхнюю и нижнюю полусферы от высоты носителя.
				},  
				
	controller = {
		boost_start = 0.0,
		march_start = 0.5,
	},
	
	boost = {
		impulse								= 218,
		fuel_mass							= 0,
		work_time							= 0,
		nozzle_position						= {{-1.9, 0, 0}},
		nozzle_orientationXYZ				= {{0.0, 0.0, 0.0}},
		tail_width							= 0.4,
		smoke_color							= {1.0, 1.0, 1.0},
		smoke_transparency					= 0.9,
		custom_smoke_dissipation_factor		= 0.2,	
	},
	
	march = {
		impulse								= 218,
		fuel_mass							= 54,
		work_time							= 3.5,
		nozzle_position						= {{-1.9, 0, 0}},
		nozzle_orientationXYZ				= {{0.0, 0.0, 0.0}},
		tail_width							= 0.4,
		smoke_color							= {1.0, 1.0, 1.0},
		smoke_transparency					= 0.9,
		custom_smoke_dissipation_factor		= 0.2,
	},
	
	fm = {
		mass				= 230,  
		caliber				= 0.2,  
		wind_sigma			= 0.0,
		wind_time			= 0.0,
		tail_first			= 1,
		fins_part_val		= 0,
		rotated_fins_inp	= 0,
		delta_max			= math.rad(20),
		draw_fins_conv		= {math.rad(90),1,1},
		L					= 0.2,
		S					= 0.0324,
		Ix					= 3.5,
		Iy					= 127.4,
		Iz					= 127.4,
		
		Mxd					= 0.3 * 57.3,
		Mxw					= -44.5,

		table_scale	= 0.2,
		table_degree_values = 1,
	--	Mach	  | 0.0		0.2		0.4		0.6		0.8		1.0		1.2		1.4		1.6		1.8		2.0		2.2		2.4		2.6		2.8		3.0		3.2		3.4		3.6		3.8		4.0	 |
		Cx0 	= {	0.34,	0.34,	0.34,	0.34,	0.35,	1.10,	1.27,	1.23,	1.19,	1.12,	1.05,	1.0,	0.95,	0.91,	0.87,	0.84,	0.81,	0.78,	0.76,	0.74,	0.72 },
		CxB 	= {	0.11,	0.11,	0.11,	0.11,	0.11,	0.40,	0.19,	0.17,	0.16,	0.14,	0.13,	0.12,	0.12,	0.11,	0.11,	0.10,	0.09,	0.09,	0.08,	0.08,	0.07 },
		K1		= { 0.0056,	0.0056,	0.0056,	0.0056,	0.0056,	0.0056,	0.0056,	0.0056,	0.0052,	0.0048,	0.0045,	0.0041,	0.0037,	0.0036,	0.0034,	0.0032,	0.0031,	0.0030,	0.0029,	0.0027,	0.0026 },
		K2		= { 0.0055,	0.0055,	0.0055,	0.0055,	0.0055,	0.0055,	0.0055,	0.0055,	0.0051,	0.0047,	0.0043,	0.0037,	0.0031,	0.0032,	0.0033,	0.0035,	0.0036,	0.0037,	0.0038,	0.0039,	0.0040 },
		Cya		= { 1.14,	1.14,	1.14,	1.14,	1.14,	1.42,	1.46,	1.39,	1.32,	1.15,	1.06,	1.00,	0.94,	0.89,	0.83,	0.78,	0.73,	0.69,	0.65,	0.61,	0.57 },
		Cza		= { 1.14,	1.14,	1.14,	1.14,	1.14,	1.42,	1.46,	1.39,	1.32,	1.15,	1.06,	1.00,	0.94,	0.89,	0.83,	0.78,	0.73,	0.69,	0.65,	0.61,	0.57 },
		Mya		= { -0.5,	-0.5},
		Mza		= { -0.5,	-0.5},
		Myw		= { -2.0,	-2.0},
		Mzw		= { -2.0,	-2.0},
		A1trim	= { 10.0,	10.0},
		A2trim	= { 10.0,	10.0},
		
		model_roll = math.rad(45),
		fins_stall = 1,
	},
	
	proximity_fuze = {
		radius		= 12,
		arm_delay	= 1.6,
	},
	
	seeker = {
		delay					= 1.5,
		op_time					= 75,
		FOV						= math.rad(120),
		max_w_LOS				= math.rad(20),
		sens_near_dist			= 100,
		sens_far_dist			= 60000,
		ccm_k0					= 0.5,
		aim_sigma				= 5.5,
		height_error_k			= 100;
		height_error_max_vel	= 138;
		height_error_max_h		= 300;
		hoj						= 1,
	},

	autopilot = {
		x_channel_delay		= 0.9,
		delay				= 1.5,
		op_time				= 75,
		Kconv				= 4.0,
		Knv					= 0.02,
		Kd					= 0.4,
		Ki					= 0.1,--0.15
		Kout				= 1.0,
		Kx					= 0.1,
		Krx					= 2.0,
		fins_limit			= math.rad(20),
		fins_limit_x		= math.rad(5),
		Areq_limit			= 25.0,
		bang_bang			= 0,
		max_side_N			= 10,
		max_signal_Fi		= math.rad(12),
		rotate_fins_output	= 0,
		alg					= 0,
		PN_dist_data 		= {	15000,	1,
								9000,	1},
		null_roll			= math.rad(45),
	},
}

declare_weapon(AIM_7E)

declare_loadout({
	category 		= CAT_AIR_TO_AIR,
	CLSID	 		= "DIS_PL-11",
	attribute		= AIM_7E.wsTypeOfWeapon,
	Count 			= 1,
	Cx_pil			= 0.000894765625,
	Picture			= "us_AIM-7.png",
    PictureBlendColor = "0xffffffff",
	displayName		= AIM_7E.displayName,
	Weight			= AIM_7E.mass,
	Elements  		= {{ShapeName = "aim-7"}},
})

declare_loadout(
    {
        category = CAT_PODS,
        CLSID = "{Jeff}",
        attribute = {wsType_Weapon, wsType_GContainer, 47, WSTYPE_PLACEHOLDER},
        Picture = "L005.png",
        displayName = _("Remove Drag"),
        Weight = 0,
        Cx_pil = -0.00348,
        shape_table_data =
        {
            {
                file = "",
                life = 1,
                fire = { 0, 1},
                username = "Blank",
                index = WSTYPE_PLACEHOLDER,
            },
        },
        Elements =
        {
            {
                Position = {0, 0, 0},
                ShapeName = "",
            },
        },
    }
)


J_10C_Radar =
        {
            Name = "J-10C Radar",
            category = SENSOR_RADAR,
            type = RADAR_MULTIROLE,
            scan_volume =
            {
                azimuth = {-70.0, 70.0},
                elevation = {-50.0, 50.0}
            },
            max_measuring_distance = 250000,
            scan_period = 0.1,
		air_search = {
			
            centered_scan_volume =
            {
                azimuth_sector = 140.0,
                elevation_sector = 100.0
            },	
		RCS = 	5,
        detection_distance = {
          [HEMISPHERE_UPPER] = {
            [ASPECT_HEAD_ON] = 189000,
            [ASPECT_TAIL_ON] = 98000
          },
          [HEMISPHERE_LOWER] = {
            [ASPECT_HEAD_ON] = 161000,
            [ASPECT_TAIL_ON] = 74000
          }
            },
            lock_on_distance_coeff = 0.90,
            multiple_targets_tracking = true,
			TWS_max_targets = 4,
            velocity_limits =
            {
                    radial_velocity_min = 100.0 / 3.6,
                    relative_radial_velocity_min = 100.0 / 3.6,}
            },
           -- scan_period = 0.1,
            surface_search = {
                vehicles_detection = true,
				RCS = 100,
                RBM_detection_distance = 318000.0,
				GMTI_detection_distance = 297000.0,
                HRM_detection_distance = 42000.0
            }
        }

declare_sensor(J_10C_Radar)


declare_weapon(
	{
		category				= CAT_SHELLS,
		name					= "TYPE23_2_23x115_HEI_T",
		user_name				= _("23mm HEI-T"),
		model_name				= "tracer_bullet_red",
		v0    					= 700,
		Dv0   					= 0.0050,
		Da0     				= 0.0007,
		Da1     				= 0.0,
		mass      				= 0.188,
		round_mass 				= 0.343,	-- round + link
		cartridge_mass			= 0.155,	-- cartriges are ejected
		explosive				= 0.0152,
		life_time				= 6.0,
		caliber					= 23.0,
		s						= 0.0,
		j						= 0.0,
		l						= 0.0,
		charTime				= 0,
		cx						= { 0.25, 0.3, 0.45, 0.65, 1.1 },
		k1						= 2.3e-08,
		tracer_off				= 5,
		tracer_on				= 0.1,
		scale_tracer			= 0.5,
		scale_smoke				= 1.5,
		smoke_tail_life_time	= 0.2,
		cartridge				= 0,
	}
)

declare_weapon(
	{
		category				= CAT_SHELLS,
		name					= "TYPE23_2_23x115_HEI",
		user_name				= _("23mm HEI"),
		model_name				= "pula",
		v0    					= 715,
		Dv0   					= 0.0050,
		Da0     				= 0.0007,
		Da1     				= 0.0,
		mass      				= 0.174,
		round_mass 				= 0.329,	-- round + link
		cartridge_mass			= 0.155,	-- cartriges are ejected
		explosive				= 0.0178,
		life_time				= 6.0,
		caliber					= 23.0,
		s						= 0.0,
		j						= 0.0,
		l						= 0.0,
		charTime				= 0,
		cx						= { 0.25, 0.3, 0.45, 0.65, 1.1 },
		k1						= 2.3e-08,
		tracer_off				= 5,
		tracer_on				= 0.0,
		scale_tracer			= 0.0,
		scale_smoke				= 1.5,
		smoke_tail_life_time	= 0.2,
		cartridge				= 0,
	}
)

declare_weapon(
	{
		category				= CAT_SHELLS,
		name					= "TYPE23_2_23x115_HEI_M",
		user_name				= _("23mm HEI-M"),
		model_name				= "pula",
		v0    					= 700,
		Dv0   					= 0.0050,
		Da0     				= 0.0007,
		Da1     				= 0.0,
		mass      				= 0.186,
		round_mass 				= 0.341,	-- round + link
		cartridge_mass			= 0.155,	-- cartriges are ejected
		explosive				= 0.0192,
		life_time				= 6.0,
		caliber					= 23.0,
		s						= 0.0,
		j						= 0.0,
		l						= 0.0,
		charTime				= 0,
		cx						= { 0.25, 0.3, 0.45, 0.65, 1.1 },
		k1						= 2.3e-08,
		tracer_off				= 5,
		tracer_on				= 0.0,
		scale_tracer			= 0.0,
		scale_smoke				= 1.5,
		smoke_tail_life_time	= 0.2,
		cartridge				= 0,
	}
)

declare_weapon(
	{
		category				= CAT_SHELLS,
		name					= "TYPE23_2_23x115_API_TM",
		user_name				= _("23mm API-TM"),
		model_name				= "tracer_bullet_yellow",
		v0    					= 690,
		Dv0   					= 0.0050,
		Da0     				= 0.0007,
		Da1     				= 0.0,
		mass      				= 0.190,
		round_mass 				= 0.347,	-- round + link
		cartridge_mass			= 0.157,	-- cartriges are ejected
		explosive				= 0.0,
		life_time				= 6.0,
		caliber					= 23.0,
		AP_cap_caliber			= 23.0,
		s						= 0.0,
		j						= 0.0,
		l						= 0.0,
		charTime				= 0,
		cx						= { 0.25, 0.3, 0.45, 0.65, 1.1 },
		k1						= 2.3e-08,
		tracer_off				= 5,
		tracer_on				= 0.1,
		scale_tracer			= 0.5,
		scale_smoke				= 1.5,
		smoke_tail_life_time	= 0.2,
		cartridge				= 0,
	}
)

declare_weapon(
	{
		category				= CAT_SHELLS,
		name					= "TYPE23_2_23x115_API",
		user_name				= _("23mm API"),
		model_name				= "pula",
		v0    					= 715,
		Dv0   					= 0.0050,
		Da0     				= 0.0007,
		Da1     				= 0.0,
		mass      				= 0.174,
		round_mass 				= 0.331,	-- round + link
		cartridge_mass			= 0.157,	-- cartriges are ejected
		explosive				= 0.0,
		life_time				= 6.0,
		caliber					= 23.0,
		AP_cap_caliber			= 23.0,
		s						= 0.0,
		j						= 0.0,
		l						= 0.0,
		charTime				= 0,
		cx						= { 0.25, 0.3, 0.45, 0.65, 1.1 },
		k1						= 2.3e-08,
		tracer_off				= 5,
		tracer_on				= 0.0,
		scale_tracer			= 0.0,
		scale_smoke				= 1.5,
		smoke_tail_life_time	= 0.2,
		cartridge				= 0,
	}
)

-- Guns definition
function type23_3(tbl)

	tbl.category 		= CAT_GUN_MOUNT 
	tbl.name 	 		= "Type 23-3"
	tbl.display_name	= "Type 23-3"
	tbl.supply 	 		= 
	{
		mixes  = {
					{3, 5, 1, 5, 2, 4},
					{1},	-- HE-T
					{4},	-- AP-T
					{2},	-- HEI-M
					{3},	-- HEI
					{5},	-- API
				}, 
		shells = {
					"TYPE23_2_23x115_HEI_T", 
					"TYPE23_2_23x115_HEI_M",
					"TYPE23_2_23x115_HEI",
					"TYPE23_2_23x115_API_TM",
					"TYPE23_2_23x115_API",
				},
		
		count  = 260,
	}
	
	if tbl.mixes then 
	   tbl.supply.mixes =  tbl.mixes
	   tbl.mixes	    = nil
	end
	tbl.gun				= 
	{
		max_burst_length = 25,
		rates 			 = {3400},
		recoil_coeff 	 = 0.91,
		barrels_count 	 = 2,
	}
	if tbl.rates then 
	   tbl.gun.rates    =  tbl.rates
	   tbl.rates	    = nil
	end	
	tbl.ejector_pos 			= tbl.ejector_pos or {0.0, 0.0, 0.0}
	tbl.ejector_dir 			= tbl.ejector_dir or {-2.0, -2.0, 0.0}
	tbl.supply_position  		= tbl.supply_position or {0,  0, 0}
	tbl.aft_gun_mount 			= false
	tbl.effective_fire_distance = 1750
	tbl.drop_cartridge 			= 204
	tbl.muzzle_pos				= tbl.muzzle_pos or {0,0,0}	-- all position from connector
	tbl.azimuth_initial 		= tbl.azimuth_initial or 0   
	tbl.elevation_initial 		= tbl.elevation_initial or 0   
	if  tbl.effects == nil then
		tbl.effects = 
		{
			{ name = "FireEffect",		attenuation = 2, light_pos = { 0.5, 0.5, 0 }, light_time = 0.1, arg = tbl.effect_arg_number or 350 },
			{ name = "HeatEffectExt",	shot_heat = 20.9, barrel_k = 7.6692, body_k = 16.3548 },
			{ name = "SmokeEffect"}
		}
	end
	
	return declare_weapon(tbl)
end
-- WIP
local function add_aircraft_prop()
    acprop = {
        { id = "LaserCode100", control = 'spinbox',  label = _('Laser code for ordnance, 1x11'), defValue = 6, min = 5, max = 7, dimension = ' ', playerOnly = true},
        { id = "LaserCode10",  control = 'spinbox',  label = _('Laser code for ordnance, 11x1'), defValue = 8, min = 1, max = 8, dimension = ' ', playerOnly = true},
        { id = "LaserCode1",   control = 'spinbox',  label = _('Laser code for ordnance, 111x'), defValue = 8, min = 1, max = 8, dimension = ' ', playerOnly = true},
        { id = "AARProbe",     control = 'checkbox', label = _('Remove AAR Probe'),              defValue = false, weight = 20, arg = 901, playerOnly = true},
    }

    return acprop
end


local mech_anime = make_default_mech_animation()
	mechanimations = {
		Door0 = {
			{Transition = {"Close", "Open"},	Sequence = {{C = {{"Arg", 38, "to", 0.9, "in", 9.0},},},}, Flags = {"Reversible"},},
			{Transition = {"Open", "Close"},	Sequence = {{C = {{"Arg", 38, "to", 0.0, "in", 6.0},},},}, Flags = {"Reversible", "StepsBackwards"},},
			{Transition = {"Any", "Bailout"},	Sequence = {{C = {{"JettisonCanopy", 0},},},},},
		},
		HeadLights = {
			{Transition = {"Any", "Retract"},	Sequence = {{C = {{"Arg", 208, "set", 0.0},},},},},
			{Transition = {"Any", "Off"},		Sequence = {{C = {{"Arg", 208, "set", 0.0},},},},},
			{Transition = {"Any", "Taxi"},		Sequence = {{C = {{"Arg", 208, "set", 0.5},},},},},
			{Transition = {"Any", "High"},		Sequence = {{C = {{"Arg", 208, "set", 1.0},},},},},
		},
		ServiceHatches = {
			{Transition = {"Close", "Open"},	Sequence = {{C = {{"PosType", 3}, {"Sleep", "for", 30.0}}}, {C = {{"Arg", 24, "set", 1.0}}}}},
			{Transition = {"Open", "Close"},	Sequence = {{C = {{"PosType", 6}, {"Sleep", "for", 5.0}}}, {C = {{"Arg", 24, "set", 0.0}}}}},
		},
		CrewLadder = {
			{Transition = {"Dismantle", "Erect"},	Sequence = {{C = {{"Arg", 23, "to", 1.0, "in", 3.0}}},}},
			{Transition = {"Erect", "Dismantle"},	Sequence = {{C = {{"Arg", 23, "to", 0.0, "in", 3.0}}},}},
		},
	},

declare_loadout({
		category	= CAT_FUEL_TANKS,
		CLSID		= "{J-10C SIDE TANK}",
		attribute	=  {wsType_Air,wsType_Free_Fall,wsType_FuelTank,WSTYPE_PLACEHOLDER},
		Picture		= "PTB.png",
		displayName	= _("J-10C SIDE TANK"),
		Weight_Empty	= 0,
		Weight		= 0 + 800 * 0.802,
		Cx_pil		= 0.00175,
		shape_table_data =
		{
			{
				name	= "J-10C SIDE TANK";
				file	= "J-10C SIDE TANK";
				life	= 1;
				fire	= { 0, 1};
				username	= "J-10C SIDE TANK";
				index	= WSTYPE_PLACEHOLDER;
			},
		},
		Elements	=
		{
			{
				ShapeName	= "J-10C SIDE TANK",
			},
		},
	}
)

declare_loadout({
		category	= CAT_FUEL_TANKS,
		CLSID		= "{J-10C CENTER TANK}",
		attribute	=  {wsType_Air,wsType_Free_Fall,wsType_FuelTank,WSTYPE_PLACEHOLDER},
		Picture		= "PTB.png",
		displayName	= _("J-10C CENTER TANK"),
		Weight_Empty	= 0,
		Weight		= 0 + 1000 * 0.802,
		Cx_pil		= 0.00175,
		shape_table_data =
		{
			{
				name	= "J-10C CENTER TANK";
				file	= "J-10C CENTER TANK";
				life	= 1;
				fire	= { 0, 1};
				username	= "J-10C CENTER TANK";
				index	= WSTYPE_PLACEHOLDER;
			},
		},
		Elements	=
		{
			{
				ShapeName	= "J-10C CENTER TANK",
			},
		},
	}
)
-----------------------------------------
-----------------------------------------
mount_vfs_model_path (current_mod_path .. '/Shapes/J-10C')
mount_vfs_texture_path (current_mod_path .. '/Textures/J-10C')
mount_vfs_texture_path (current_mod_path .. '/Textures/Weapons J-10C')
mount_vfs_texture_path (current_mod_path .. '/Liveries/J-10C')
--mount_vfs_sound_path   (current_mod_path..'/Sounds')	

local wheel_touch_comp = 0.02

-- WOLALIGHT_STROBES          = 1
-- WOLALIGHT_SPOTS            = 2
-- WOLALIGHT_LANDING_LIGHTS   = 2
-- WOLALIGHT_NAVLIGHTS        = 3
-- WOLALIGHT_FORMATION_LIGHTS = 4
-- WOLALIGHT_TIPS_LIGHTS      = 5
-- WOLALIGHT_TAXI_LIGHTS      = 6
-- WOLALIGHT_BEACONS          = 7
-- WOLALIGHT_CABIN_BOARDING   = 8
-- WOLALIGHT_CABIN_NIGHT      = 9
-- WOLALIGHT_REFUEL_LIGHTS    = 10
-- WOLALIGHT_PROJECTORS       = 11
-- WOLALIGHT_AUX_LIGHTS       = 12
-- WOLALIGHT_IR_FORMATION     = 13

local WOLALIGHT_CUSTOM_NAV    = WOLALIGHT_IR_FORMATION + 1
local WOLALIGHT_CUSTOM_ANTI   = WOLALIGHT_STROBES + 1

JF_17 = {
    Name             = 'JF-17',
    DisplayName      = _('J-10C'),
    Picture          = 'J-10C.png',
    Rate             = 50, -- RewardPoint in Multiplayer
    Shape            = 'J-10C',
	livery_entry    =  "J-10C",		
    shape_table_data = {
        {
            file        = 'J-10C',
            life        = 18, -- lifebar
            vis         = 3, -- visibility gain.
            desrt       = 'JF-17-oblomok', -- Name of destroyed object file name
            fire        = {300, 2}, -- Fire on the ground after destoyed: 300sec 2m
            username    = 'JF-17',
            index       = WSTYPE_PLACEHOLDER,
            classname   = "lLandPlane",
            positioning = "BYNORMAL",
        },
        {
            name = "JF-17-oblomok",
            file = "JF-17-oblomok",
            fire = {240, 2},
        },
    },

    -------------------------
    mapclasskey = "P0091000024",
    WorldID     = WSTYPE_PLACEHOLDER,
    attribute   = {wsType_Air, wsType_Airplane, wsType_Fighter, WSTYPE_PLACEHOLDER, "Multirole fighters", "Refuelable", "Datalink", "Link16"},
    Categories  = {"{78EFB7A2-FD52-4b57-A6A6-3BF0E1D6555F}", "Interceptor",},
    -- Countries   = {'China', 'Pakistan'},
    country_of_origin = 'CHN',
    date_of_introduction = 1998.3, --
    -------------------------
    -- add model draw args for network transmitting to this draw_args table (32 limit)
    net_animation =
    {
        -- light [8]
        83, 190, 191, 192, 200, 201, 208, 209,

        -- canopy/chock
        38, 23,
        -- LEF [4]
        130, 131, 132, 133,
        -- speedbrake [4]
        182, 184, 186, 188,
        -- drag chute
        35, 36, 37, 334, 335,
        611, 612, 613,

        419, 900, 901,

        -- test [10]
        950,
        951,
        952,
        953,
        954,
        955,
        956,
        957,
        958,
        959,
        961,
        962,
    },

	ColdStartDefaultControls = {
		[23] 	= 1.0,
		[50] 	= 0.5,		-- no Pilot		
	},	

    mechanimations = mech_anime,

    -------------------------
    M_empty                    = 5090.0,    -- JF-17 with pilot and nose load, kg --6586 --4840
    M_nominal                  = 5090+2500,    -- JF-17 kg (Empty Plus Full Internal Fuel) --8339.0
    M_max                      = 5190+2500+4600,   -- JF-17 kg (Maximum Take Off Weight)
    M_fuel_max                 = 2500.0,    -- JF-17 kg (Internal Fuel Only)
    H_max                      = 18000,     -- JF-17 m  (Maximum Operational Ceiling)
    average_fuel_consumption   = 0.065,     --
    CAS_min                    = 58,        --
    V_opt                      = 220,       --
    V_take_off                 = 65.0,    -- Take off speed in m/s (for AI)
    V_land                     = 60,      -- Land speed in m/s (for AI)
    V_max_sea_level            = 412,     -- Max speed at sea level in m/s (for AI)
    V_max_h                    = 700,     -- Max speed at max altitude in m/s (for AI)
    Vy_max                     = 304,     -- Max climb speed in m/s (for AI)
    Mach_max                   = 2.2,     -- Max speed in Mach (for AI)
    Ny_min                     = -3,        -- Min G (for AI)
    Ny_max                     = 9.0,     -- Max G (for AI)
    Ny_max_e                   = 9.0,     -- Max G (for AI)
    AOA_take_off               = 0.16,    -- AoA in take off (for AI)
    bank_angle_max             = 90,      -- Max bank angle (for AI)
    has_afteburner             = true,    -- AFB yes/no
    has_speedbrake             = true,    -- Speedbrake yes/no

    -----------------------------------------------------------------------
    ----------------- SUSPENSION CODE BEGINS
    -----------------------------------------------------------------------
    tand_gear_max                            = 0.57, --2.1445, -- tangent on maximum yaw angle of front wheel, 65 degrees tan(64deg)
    
	--nose_gear_pos                            = {3.752,	-1.9+wheel_touch_comp, 0.0},    -- nosegear coord==前轮
    nose_gear_pos                            = {3.15,   -1.44-0.25+wheel_touch_comp, -0.000},    -- nosegear coord==前轮
    nose_gear_wheel_diameter                 = 0.754,            -- in m
    nose_gear_amortizer_direct_stroke        = 0,              -- down from nose_gear_pos !!!
    nose_gear_amortizer_reversal_stroke      = -0.150293,                -- up
    nose_gear_amortizer_normal_weight_stroke = -0.14,                -- down from nose_gear_pos

    --main_gear_pos                            = {-0.53039, -1.345957-0.33+wheel_touch_comp, 1.14},    -- main gear coords==后轮
    --main_gear_pos                            = {-0.423,	-2.115+wheel_touch_comp, -1.387},    -- main gear coords==后轮
    main_gear_pos                            = {-1.92,  -1.39-0.33+wheel_touch_comp,  1.287},    -- main gear coords==后轮
    main_gear_wheel_diameter                 = 0.972,            -- in m
    main_gear_amortizer_direct_stroke        = 0,        -- down from main_gear_pos !!!
    main_gear_amortizer_reversal_stroke      = -0.164258,     -- up
    main_gear_amortizer_normal_weight_stroke = -0.150,                -- down from main_gear_pos
    -----------------------------------------------------------------------
    ----------------- SUSPENSION CODE ENDS
    -----------------------------------------------------------------------

    --brakeshute_name           = 4,        -- Landing - brake chute visual shape after separation
    brakeshute_name           = "JF-17_dragchute",

    tanker_type               = 4,        -- Tanker type if the plane is airrefuel capable (same type as F-14, aka drogue basket)
    is_tanker                 = false,    -- Tanker yes/no
    --air_refuel_receptacle_pos = {5.561657, 0.769126, 1.084903}, -- refuel coords
    air_refuel_receptacle_pos = {7.19,	1.145,	0.957}, -- refuel coords

    --wing_tip_pos              = {-2.9, -0.08, 4.48}, -- wingtip coords for visual effects
    wing_tip_pos              = {-4.132,	-0.307,	 4.859}, -- wingtip coords for visual effects
    wing_area                 = 37,        -- JF-17 wing area in m2
    wing_span                 = 9.8,        -- JF-17 wing spain in m,
    wing_type                 = 0,        -- Fixed wing
    flaps_maneuver            = 1.0,        -- Max flaps in take-off and maneuver (0.5 = 1st stage, 1.0 = 2nd stage) (for AI)

    thrust_sum_max            = 4449,
    thrust_sum_ab             = 7339,

    length                    = 16.9,    -- JF-17 full lenght in m
    height                    = 5.70,        -- JF-17 height in m
    range                     = 2480,        -- Max range in km (for AI)
    RCS                       = 4.0,        -- Radar Cross Section m2
    IR_emission_coeff         = 0.78,        -- Normal engine -- IR_emission_coeff = 1 is Su-27 without afterburner. It is reference.
    IR_emission_coeff_ab      = 2.5,        -- With afterburner
    --sound_name = "aircraft\JF-17\Sounds",

    engines_count   = 1, -- Engines count
    engines_nozzles = {
        [1] = {
            pos                 = {-6.979,	0.502,	0}, -- nozzle coords
            elevation           = 0, -- AFB cone elevation
            diameter            = 1.130, -- AFB cone diameter
            exhaust_length_ab   = 9, -- lenght in m
            exhaust_length_ab_K = 0.5, -- AB animation
            smokiness_level     = 0.6,
			afterburner_effect_texture = "afterburner_J10C",
        }, -- end of [1]
    }, -- end of engines_nozzles
    apu_rpm_delay_ = 4, -- launch delay (for sound)

    crew_size    = 1,
    crew_members = {
        [1] = {
            ejection_through_canopy = true,
            ejection_play_arg   = 990,
            canopy_arg          = 38,			
            --ejection_seat_name  = "pilot_f15_00_seat", -- temp
            --pilot_name          = "pilot_f15_00", -- temp
          --  ejection_seat_name  = "JF-17_seat",
           -- pilot_name          = "JF-17_pilot",
			ejection_seat_name		= 'pilot_j11a_seat',
			pilot_name		   		= "pilot_j11a",
            drop_parachute_name = "pilot_j11a_parachute",
            drop_canopy_name    = "JF-17_fonar",
            pos                 = {3.035,	0.169,	0.005},
            canopy_pos          = {2.677,	2.677,	0},
            g_suit              = 5,
            bailout_arg         = -1,			
        }, -- end of [1]
    }, -- end of crew_members

    Navpoint_Panel = true,
    Fixpoint_Panel = true,

    --dataCartridge = true,

    HumanRadio = {
        editable     = true,
        frequency    = 243.0,
        minFrequency = 30.000,
        maxFrequency = 399.975,
        rangeFrequency = {
            {min =  30.0, max =  87.995, modulation = MODULATION_FM},
            {min = 118.0, max = 135.995, modulation = MODULATION_AM},
            {min = 136.0, max = 155.995, modulation = MODULATION_AM_AND_FM},
            {min = 156.0, max = 173.995, modulation = MODULATION_FM},
            {min = 225.0, max = 399.975, modulation = MODULATION_AM_AND_FM}
        },
        modulation = MODULATION_AM,
    },

    TACAN_AA = true,

    panelRadio = {
        [1] = {
            name = _("COM 1/2 Preset"),
            range = {
                -- {min =  30.0, max =  87.995, modulation = MODULATION_FM},
                -- {min = 118.0, max = 135.995, modulation = MODULATION_AM},
                -- {min = 136.0, max = 155.995, modulation = MODULATION_AM_AND_FM},
                -- {min = 156.0, max = 173.995, modulation = MODULATION_FM},
                -- {min = 225.0, max = 399.975, modulation = MODULATION_AM_AND_FM},
                {min =  30.0, max = 399.995, modulation = MODULATION_AM_AND_FM},
            },
            channels = {
                [1]  = { name = _("Channel 1"),     default = 108.0, modulation = _("AM") },
                [2]  = { name = _("Channel 2"),     default = 108.5, modulation = _("AM") },
                [3]  = { name = _("Channel 3"),     default = 109.0, modulation = _("AM") },
                [4]  = { name = _("Channel 4"),     default = 109.5, modulation = _("AM") },
                [5]  = { name = _("Channel 5"),     default = 110.0, modulation = _("AM") },
                [6]  = { name = _("Channel 6"),     default = 110.5, modulation = _("AM") },
                [7]  = { name = _("Channel 7"),     default = 111.0, modulation = _("AM") },
                [8]  = { name = _("Channel 8"),     default = 111.5, modulation = _("AM") },
                [9]  = { name = _("Channel 9"),     default = 112.0, modulation = _("AM") },
                [10] = { name = _("Channel 10"),    default = 112.5, modulation = _("AM") },
                [11] = { name = _("Channel 11"),    default = 113.0, modulation = _("AM") },
                [12] = { name = _("Channel 12"),    default = 113.5, modulation = _("AM") },
                [13] = { name = _("Channel 13"),    default = 114.0, modulation = _("AM") },
                [14] = { name = _("Channel 14"),    default = 114.5, modulation = _("AM") },
                [15] = { name = _("Channel 15"),    default = 115.0, modulation = _("AM") },
                [16] = { name = _("Channel 16"),    default = 115.5, modulation = _("AM") },
                [17] = { name = _("Channel 17"),    default = 116.0, modulation = _("AM") },
                [18] = { name = _("Channel 18"),    default = 116.5, modulation = _("AM") },
                [19] = { name = _("Channel 19"),    default = 117.0, modulation = _("AM") },
                [20] = { name = _("Channel 20"),    default = 117.5, modulation = _("AM") },
            }
        },
    },

    -- Aircraft Additional Properties
    AddPropAircraft = add_aircraft_prop(),

    -- Countermeasures

    passivCounterm = {
        CMDS_Edit         = true,
		SingleChargeTotal = 120,
		chaff = {default = 60, increment = 30, chargeSz = 1},
		flare = {default = 60, increment = 30, chargeSz = 1},
    },

    chaff_flare_dispenser = {
        [1] = { dir = {0, -1.0, 0.1}, pos = {-3.703, -0.302, 0.639}, }, -- Flares L
        [2] = { dir = {0, -1.0, -0.1}, pos = {-3.703, -0.302, -0.639}, }, -- Flares R
        [3] = { dir = {0, 1.0, 0}, pos = {-3.13, -0.1, 1.108}, }, -- Chaffs L
        [4] = { dir = {0, 1.0, 0}, pos = {-3.13, -0.1, -1.108}, }, -- Chaffs R
    },

    --sensors
    Sensors = {
        RADAR = "J-10C Radar",
        RWR   = "Abstract RWR",
    },
    detection_range_max   = 180.0, --300000.00
    radar_can_see_ground  = true,
    EPLRS                 = true,

    CanopyGeometry = {
        azimuth   = {-170.0, 170.0}, --
        elevation = {-50.0, 90.0} --
    },

    Guns = {
        gun_mount("GSh_23_2",
        {
            count = 250
        },
        {
			muzzle_pos = { 2.901,	-0.583,	-0.371},
            --muzzle_pos_connector   = "GUN_POINT",
            supply_position        = {2.6, -0.4, 0.0},
            drop_cartridge         = 204,
            ejector_pos_connector  = "GUN_EJECTOR_01",
            ejector_dir            = {2,-2,0},
            -- elevation_initial = -1.50,
        }),
    },

    Pylons = {
        -- LEFT WING
        pylon(1, 0, -1.145, -0.45, -3.787,
            {
                use_full_connector_position = true, connector = "str_pnt_001", arg = 308, arg_value = 0
            },
            {
			-- IR AAM
                { CLSID = "DIS_PL-5EII", arg_value = 1.0, Cx_gain = 0.5}, -- wing tip gain
				{ CLSID = "DIS_PL-8B"  , arg_value = 1.0 },
				{ CLSID = "{PLAAF_PL-10E}" , arg_value = 1.0, Cx_gain = 0.5},					
				{ CLSID = "B-8M1 - 20 S-8OFP2" ,arg_value = 1.0, Cx_gain = 0.5},
				{ CLSID = "DIS_SD-10", arg_value = 1.0, Cx_gain = 0.5 },		
				{ CLSID = "{ORO57K_S5M_HEFRAG}" ,arg_value = 1.0, Cx_gain = 0.5, attach_point_position = {0.02, -0.14, 0} },				
				{ CLSID = "{F72F47E5-C83A-4B85-96ED-D3E46671EE9A}" ,arg_value = 1.0, Cx_gain = 0.5}, --B-8M1 - 20 S-8KOM
                { CLSID = "{FC56DF80-9B09-44C5-8976-DCFAFF219062}" ,arg_value = 1.0, Cx_gain = 0.5}, --B-13L - 5 S-13 OF
                { CLSID = "{A0648264-4BC0-4EE8-A543-D119F6BA4257}" ,arg_value = 1.0, Cx_gain = 0.5}, --S-25 OFM
				{ CLSID = "{3DFB7320-AB0E-11d7-9897-000476191836}" ,arg_value = 1.0, Cx_gain = 0.5}, -- S-8TsM

                -- Smoke Generator pods
                { CLSID = 'DIS_SMOKE_GENERATOR_R'},
                { CLSID = 'DIS_SMOKE_GENERATOR_G'},
                { CLSID = 'DIS_SMOKE_GENERATOR_B'},
                { CLSID = 'DIS_SMOKE_GENERATOR_W'},
                { CLSID = 'DIS_SMOKE_GENERATOR_Y'},
                { CLSID = 'DIS_SMOKE_GENERATOR_O'},
            }
        ),
        pylon(2, 0, -0.845, -0.46, -2.93,
            {
                use_full_connector_position = true, connector = "str_pnt_002", arg = 309, arg_value = 0
            },
            {
			-- IR AAM 
                { CLSID = "DIS_PL-5EII", arg_value = 1.0 },
                { CLSID = "DIS_PL-8A"  , arg_value = 1.0 },
                { CLSID = "DIS_PL-8B"  , arg_value = 1.0 },
	            { CLSID = "{PLAAF_PL-10E}"   , arg_value = 1.0 },	--PL-10E
                { CLSID = 'DIS_PL-12'  , arg_value = 1.0 },	--PL-12	  
                { CLSID = "{J10C_PL15}" , arg_value = 1.0 },	--Su30_PL-15				
						  
		-- BVRAAM
                { CLSID = "DIS_SD-10", arg_value = 1.0 },
                { CLSID = "DIS_LD-10", arg_value = 1.0 },				
                { CLSID = "DIS_SD-10_DUAL_L", arg_value = -1,  attach_point_position = {0, 0.29,-0.10}}, --attach_point_position = {0, 0.525, -0.2}
                { CLSID = "DIS_LD-10_DUAL_L", arg_value = -1,  attach_point_position = {0, 0.29,-0.10}}, --attach_point_position = {0, 0.525, -0.2}	
                { CLSID = 'J10C_PL-15_DUAL', arg_value = -1,  attach_point_position = {0, 0.29, -0.10}},						

				
                { CLSID = "DIS_C-802AK", arg_value = 1.0, Type = 1 },
				{ CLSID = "DIS_CM-400AKG", arg_value = 1.0, Type = 1  },	
                { CLSID = 'DIS_CM-802AKG', arg_value = 1.0, Type = 1 },
				{ CLSID = "DIS_C-701T", arg_value = 1.0, Type = 1 },
				{ CLSID = "DIS_C-701IR", arg_value = 1.0, Type = 1 },

			-- Guide Bombs
                { CLSID = "DIS_LS_6_500", arg_value = 1.0, Type = 1,attach_point_position = {-0.2, -0.31, 0.0}   },
                { CLSID = "DIS_GB6", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0}   },  
                { CLSID = "DIS_GB6_TSP", arg_value = 1.0, Type = 1 ,attach_point_position = {-0.3, -0.32, 0.0}  },
                { CLSID = "DIS_GB6_HE", arg_value = 1.0, Type = 1 ,attach_point_position = {-0.3, -0.32, 0.0}  }, --, attach_point_position = {0, 0.325, 0}				
				
                { CLSID = "DIS_GBU_10", arg_value = 1.0 }, -- GBU-10
                { CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12					
                { CLSID = "DIS_GBU_16", arg_value = 1.0 }, -- GBU-16
              --  { CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12
                { CLSID = "DIS_LS_6_100", arg_value = 1.0},
				{ CLSID = "DIS_LS_6_250", arg_value = 1.0},
                { CLSID = "DIS_GBU_12_DUAL_GDJ_II19_L", arg_value = 1.0 }, -- GBU-10					
                { CLSID = "DIS_LS_6_100_DUAL_L", arg_value = 1.0},
		        { CLSID = "DIS_LS_6_250_DUAL_L", arg_value = 1.0},
				{ CLSID = "DIS_MK_20_DUAL_GDJ_II19_L", arg_value = 1.0},
				{ CLSID = "DIS_MK_82_DUAL_GDJ_II19_L", arg_value = 1.0},
				{ CLSID = "DIS_MK_82S_DUAL_GDJ_II19_L", arg_value = 1.0},					

			-- Unguided Bombs
               -- { CLSID = "{7A44FF09-527C-4B7E-B42B-3F111CFE50FB}", arg_value = 0.6 }, -- Mk-83
                { CLSID = "DIS_BOMB_250_3", arg_value = 1.0 }, -- 250-3

                { CLSID = "DIS_MK_20", arg_value = 1.0 }, -- Mk-20 Rockeye --DIS_MK_20
				

                { CLSID = "DIS_TYPE200", arg_value = 1.0 },
                { CLSID = "DIS_TYPE200_DUAL_L", arg_value = 1.0 },

                -- dual bomb
                --{ CLSID = "DIS_MK_20_DUAL_GDJ_II19_L",  arg_value = 0.3 }, -- Mk-20 Rockeye x2 gjd-ii19

                -- rockets
                { CLSID = 'DIS_BRM1_90', arg_value = 1.0 },
                { CLSID = 'DIS_HF20_90_1_HE', arg_value = 1.0 },
                { CLSID = "{ORO57K_S5M_HEFRAG}", arg_value = 1.0,attach_point_position = {0.0, -0.14, 0.0}    },
				

                -- pod
                { CLSID = "DIS_WMD7",      arg_value = 1.0 },
                { CLSID = "DIS_AKG_DLPOD", arg_value = 1.0 },

                -- Smoke Generator pods
                { CLSID = 'DIS_SMOKE_GENERATOR_R', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_G', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_B', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_W', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_Y', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_O', arg_value = 0.1},
				
            }
        ),
        pylon(3, 0, 0.103, -0.46, -1.834,
            {
                use_full_connector_position = true, connector = "str_pnt_003", arg = 310, arg_value = 0
            },
            {
				{ CLSID = "DIS_PL-8B"  , arg_value = 1.0 },
	            { CLSID = "{PLAAF_PL-10E}"  , arg_value = 1.0 },	--PL-10E				
				{ CLSID = 'DIS_PL-12'  , arg_value = 1.0 },
				
				-- Guided Bombs
                { CLSID = "DIS_LS_6_500", arg_value = 1.0, Type = 1,attach_point_position = {-0.2, -0.31, 0.0} },
                { CLSID = "DIS_GB6", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0} },  --, attach_point_position = {0, 0.325, 0}
                { CLSID = "DIS_GB6_TSP", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0} }, --, attach_point_position = {0, 0.325, 0}
                { CLSID = "DIS_GB6_HE", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0} }, --, attach_point_position = {0, 0.325, 0}			

				-- Tanks
				-- Plus center tank
                { CLSID = "{J-10C SIDE TANK}", arg_value = 0.5,  attach_point_position = {-0.75, 0.14, 0}}, 					

				-- Unguided Bombs
                --{ CLSID = "{7A44FF09-527C-4B7E-B42B-3F111CFE50FB}", arg_value = 1.0 }, -- Mk-83
                --{ CLSID = "{AB8B8299-F1CC-4359-89B5-2172E0CF4A5A}", arg_value = 1.0 }, -- Mk-84
                { CLSID = "DIS_BOMB_250_3", arg_value = 1.0 }, -- 250-3
		        { CLSID = "DIS_C-802AK", arg_value = 1.0, Type = 1 },
                { CLSID = 'DIS_CM-802AKG', arg_value = 1.0, Type = 1 },


                { CLSID = "DIS_MK_20", arg_value = 1.0 }, -- Mk-20 Rockeye --DIS_MK_20

                { CLSID = "DIS_GBU_10", arg_value = 1.0 }, -- GBU-10
                { CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12					
                { CLSID = "DIS_GBU_16", arg_value = 1.0 }, -- GBU-16
              --  { CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12
                { CLSID = "DIS_LS_6_100", arg_value = 1.0},
				{ CLSID = "DIS_LS_6_250", arg_value = 1.0},
                { CLSID = "DIS_GBU_12_DUAL_GDJ_II19_L", arg_value = 1.0 }, -- GBU-10					
                { CLSID = "DIS_LS_6_100_DUAL_L", arg_value = 1.0},
		        { CLSID = "DIS_LS_6_250_DUAL_L", arg_value = 1.0},
				{ CLSID = "DIS_MK_20_DUAL_GDJ_II19_L", arg_value = 1.0},
				{ CLSID = "DIS_MK_82_DUAL_GDJ_II19_L", arg_value = 1.0},
				{ CLSID = "DIS_MK_82S_DUAL_GDJ_II19_L", arg_value = 1.0},	

                { CLSID = "DIS_TYPE200", arg_value = 1.0 },

                -- rockets
                { CLSID = 'DIS_BRM1_90', arg_value = 1.0 },
                { CLSID = 'DIS_HF20_90_1_HE', arg_value = 1.0 },
				
                -- rockets	dual
                { CLSID = "DIS_LAU68_MK5_DUAL_GDJ_II19_L", arg_value = 1.0 },					
				
				 
                { CLSID = "DIS_WMD7",      arg_value = 1.0},
                { CLSID = "DIS_AKG_DLPOD", arg_value = 1.0},
                { CLSID = "DIS_SPJ_POD",   arg_value = 1.0},	

				{ CLSID = "{J10C_PL15}" , arg_value = 1.0 },				

            }
        ),
        pylon(4, 0, -0.75, -0.61, 0.02,
            {
                use_full_connector_position = true, connector = "str_pnt_004", arg = 311, arg_value = 0
            },
            {
				-- Tanks
				-- Plus center tank
                { CLSID = "{J-10C CENTER TANK}", arg_value = 0.9},

                { CLSID = '{J10C_PL15}'	   , arg_value = 0.9 },	--Su30_PL-15				

                { CLSID = "{F72F47E5-C83A-4B85-96ED-D3E46671EE9A}" ,arg_value = 0.9 }, --B-8M1 - 20 S-8KOM
                { CLSID = "{FC56DF80-9B09-44C5-8976-DCFAFF219062}" ,arg_value = 0.9 },  --B-13L - 5 S-13 OF
                { CLSID = "{A0648264-4BC0-4EE8-A543-D119F6BA4257}" ,arg_value = 0.9 }, --S-25 OFM
				{ CLSID = "B-8M1 - 20 S-8OFP2"                     ,arg_value = 0.9 },
				{ CLSID = "{3DFB7320-AB0E-11d7-9897-000476191836}" ,arg_value = 0.9 }, -- S-8TsM

				-- Guided Bombs
                { CLSID = "DIS_GBU_10", arg_value = 0.9}, -- GBU-10
                { CLSID = "DIS_GBU_12", arg_value = 0.9 }, -- GBU-12					
                { CLSID = "DIS_GBU_16", arg_value = 0.9}, -- GBU-16
				{ CLSID = "DIS_CM-400AKG", arg_value = 0.9},
		        { CLSID = "DIS_LS_6_250", arg_value = 0.9},
		        { CLSID = "DIS_LS_6_500", arg_value = 0.9},
		        { CLSID = "DIS_C-802AK", arg_value = 0.9},

                { CLSID = "DIS_WMD7",      arg_value = 0.9},
                { CLSID = "DIS_AKG_DLPOD", arg_value = 0.9},
                { CLSID = "DIS_SPJ_POD",   arg_value = 0.9},

                -- Smoke Generator pods
                { CLSID = 'DIS_SMOKE_GENERATOR_R', arg_value = 1.0},
                { CLSID = 'DIS_SMOKE_GENERATOR_G', arg_value = 1.0},
                { CLSID = 'DIS_SMOKE_GENERATOR_B', arg_value = 1.0},
                { CLSID = 'DIS_SMOKE_GENERATOR_W', arg_value = 1.0},
                { CLSID = 'DIS_SMOKE_GENERATOR_Y', arg_value = 1.0},
                { CLSID = 'DIS_SMOKE_GENERATOR_O', arg_value = 1.0},
				
				{ CLSID = "DIS_LD-10", arg_value = 1.0 },
            }
        ),		
        pylon(5, 0, 0.103, -0.46, 1.834,
            {
                use_full_connector_position = true, connector = "str_pnt_005", arg = 312, arg_value = 0
            },
            {
			
				{ CLSID = "DIS_PL-8B"  , arg_value = 1.0 },
	            { CLSID = "{PLAAF_PL-10E}"  , arg_value = 1.0 },	--PL-10E				
				{ CLSID = 'DIS_PL-12'  , arg_value = 1.0 },
				-- Guided Bombs
                { CLSID = "DIS_LS_6_500", arg_value = 1.0, Type = 1,attach_point_position = {-0.2, -0.31, 0.0} },
                { CLSID = "DIS_GB6", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0} },  --, attach_point_position = {0, 0.325, 0}
                { CLSID = "DIS_GB6_TSP", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0} }, --, attach_point_position = {0, 0.325, 0}
                { CLSID = "DIS_GB6_HE", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0} }, --, attach_point_position = {0, 0.325, 0}		
				
                { CLSID = "DIS_GBU_10", arg_value = 1.0 }, -- GBU-10
                { CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12					
                { CLSID = "DIS_GBU_16", arg_value = 1.0 }, -- GBU-16
               -- { CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12
                { CLSID = "DIS_LS_6_100", arg_value = 1.0},
				{ CLSID = "DIS_LS_6_250", arg_value = 1.0},
                { CLSID = "DIS_GBU_12_DUAL_GDJ_II19_R", arg_value = 1.0 }, -- GBU-10					
				{ CLSID = "DIS_LS_6_250_DUAL_R", arg_value = 1.0},	
                { CLSID = "DIS_LS_6_100_DUAL_R", arg_value = 1.0},
				{ CLSID = "DIS_MK_20_DUAL_GDJ_II19_R", arg_value = 1.0},
				{ CLSID = "DIS_MK_82_DUAL_GDJ_II19_R", arg_value = 1.0},
				{ CLSID = "DIS_MK_82S_DUAL_GDJ_II19_R", arg_value = 1.0},					

				-- Tanks
				-- Plus center tank
                { CLSID = "{J-10C SIDE TANK}", arg_value = 0.5,  attach_point_position = {-0.75, 0.14, 0}}, 			

			-- Unguided Bombs
                --{ CLSID = "{7A44FF09-527C-4B7E-B42B-3F111CFE50FB}", arg_value = 1.0 }, -- Mk-83
                --{ CLSID = "{AB8B8299-F1CC-4359-89B5-2172E0CF4A5A}", arg_value = 1.0 }, -- Mk-84
                { CLSID = "DIS_BOMB_250_3", arg_value = 0.5 }, -- 250-3
		        { CLSID = "DIS_C-802AK", arg_value = 1.0, Type = 1 },
                { CLSID = 'DIS_CM-802AKG', arg_value = 1.0, Type = 1 },

                { CLSID = "DIS_MK_20", arg_value = 1.0 }, -- Mk-20 Rockeye --DIS_MK_20


                { CLSID = "DIS_TYPE200", arg_value = 1.0 },

                -- rockets
                { CLSID = 'DIS_BRM1_90', arg_value = 1.0 },
                { CLSID = 'DIS_HF20_90_1_HE', arg_value = 1.0 },
				
                -- rockets	dual
                { CLSID = "DIS_LAU68_MK5_DUAL_GDJ_II19_R", arg_value = 1.0 },					
				 
                { CLSID = "DIS_WMD7",      arg_value = 1.0},
                { CLSID = "DIS_AKG_DLPOD", arg_value = 1.0},
                { CLSID = "DIS_SPJ_POD",   arg_value = 1.0},

				{ CLSID = "DIS_LD-10", arg_value = 1.0 },
				{ CLSID = "{J10C_PL15}" , arg_value = 1.0 },				
            }
        ),
        pylon(6, 0, -0.845, -0.46, 2.93,
            {
                use_full_connector_position = true, connector = "str_pnt_006", arg = 313, arg_value = 0
            },
            {
			-- IR AAM
                { CLSID = "DIS_PL-5EII", arg_value = 1.0 },
                { CLSID = "DIS_PL-8A"  , arg_value = 1.0 },
                { CLSID = "DIS_PL-8B"  , arg_value = 1.0 },
	            { CLSID = "{PLAAF_PL-10E}"  , arg_value = 1.0 },	--PL-10E
                { CLSID = 'DIS_PL-12'  , arg_value = 1.0 },	--PL-12	  
                { CLSID = "{J10C_PL15}" , arg_value = 1.0 },	--Su30_PL-15					
				
		-- BVRAAM
                { CLSID = "DIS_SD-10", arg_value = 1.0 },
				{ CLSID = "DIS_CM-400AKG", arg_value = 1.0 },
                { CLSID = "DIS_SD-10_DUAL_R", arg_value = -1,  attach_point_position = {0, 0.29,-0.10}}, --attach_point_position = {0, 0.525, -0.2}
                { CLSID = "DIS_LD-10_DUAL_R", arg_value = -1,  attach_point_position = {0, 0.29,-0.10}}, --attach_point_position = {0, 0.525, -0.2}	
                { CLSID = 'J10C_PL-15_DUAL', arg_value = -1,  attach_point_position = {0, 0.29, -0.10}},				

					

			-- AGM
                { CLSID = "DIS_LD-10", arg_value = 1.0 },
				
				
                { CLSID = "DIS_C-802AK", arg_value = 1.0, Type = 1 },
                { CLSID = 'DIS_CM-802AKG', arg_value = 1.0, Type = 1 },
		        { CLSID = "DIS_C-701T", arg_value = 1.0, Type = 1 },
                { CLSID = "DIS_C-701IR", arg_value = 1.0, Type = 1 },				

				-- Guided Bombs
                { CLSID = "DIS_LS_6_500", arg_value = 1.0, Type = 1,attach_point_position = {-0.2, -0.31, 0.0}   },
                { CLSID = "DIS_GB6", arg_value = 1.0, Type = 1,attach_point_position = {-0.3, -0.32, 0.0}   },  
                { CLSID = "DIS_GB6_TSP", arg_value = 1.0, Type = 1 ,attach_point_position = {-0.3, -0.32, 0.0}  },
                { CLSID = "DIS_GB6_HE", arg_value = 1.0, Type = 1 ,attach_point_position = {-0.3, -0.32, 0.0}  }, --, attach_point_position = {0, 0.325, 0}				
				
                { CLSID = "DIS_GBU_10", arg_value = 1.0 }, -- GBU-10
                { CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12				
                { CLSID = "DIS_GBU_16", arg_value = 1.0 }, -- GBU-16
                --{ CLSID = "DIS_GBU_12", arg_value = 1.0 }, -- GBU-12
                { CLSID = "DIS_LS_6_100", arg_value = 1.0},
				{ CLSID = "DIS_LS_6_250", arg_value = 1.0},
                { CLSID = "DIS_GBU_12_DUAL_GDJ_II19_R", arg_value = 1.0 }, -- GBU-10					
				{ CLSID = "DIS_LS_6_250_DUAL_R", arg_value = 1.0},	
                { CLSID = "DIS_LS_6_100_DUAL_R", arg_value = 1.0},
				{ CLSID = "DIS_MK_20_DUAL_GDJ_II19_R", arg_value = 1.0},
				{ CLSID = "DIS_MK_82_DUAL_GDJ_II19_R", arg_value = 1.0},
				{ CLSID = "DIS_MK_82S_DUAL_GDJ_II19_R", arg_value = 1.0},					

			-- Unguided Bombs
               -- { CLSID = "{7A44FF09-527C-4B7E-B42B-3F111CFE50FB}", arg_value = 0.6 }, -- Mk-83
                { CLSID = "DIS_BOMB_250_3", arg_value = 1.0 }, -- 250-3

                { CLSID = "DIS_MK_20", arg_value = 1.0 }, -- Mk-20 Rockeye --DIS_MK_20
			   

                { CLSID = "DIS_TYPE200", arg_value = 1.0 },
                { CLSID = "DIS_TYPE200_DUAL_R", arg_value = 1.0 },

                -- dual bomb
           --     { CLSID = "DIS_MK_20_DUAL_GDJ_II19_R",  arg_value = 0.3 }, -- Mk-20 Rockeye x2 gjd-ii19

                -- rockets
                { CLSID = 'DIS_BRM1_90', arg_value = 1.0 },
                { CLSID = 'DIS_HF20_90_1_HE', arg_value = 1.0 },
                { CLSID = "{ORO57K_S5M_HEFRAG}", arg_value = 1.0,attach_point_position = {0.0, -0.14, 0.0}   },					

                -- pod
                { CLSID = "DIS_WMD7",      arg_value = 1.0 },
                { CLSID = "DIS_AKG_DLPOD", arg_value = 1.0 },

                -- Smoke Generator pods
                { CLSID = 'DIS_SMOKE_GENERATOR_R', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_G', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_B', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_W', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_Y', arg_value = 0.1},
                { CLSID = 'DIS_SMOKE_GENERATOR_O', arg_value = 0.1},
				
            }
        ),
        pylon(7, 0, -1.145, -0.45, 3.787,
            {
                use_full_connector_position = true, connector = "str_pnt_007", arg = 314, arg_value = 0
            },
            {
			-- IR AAM
                { CLSID = "DIS_PL-5EII", arg_value = 1.0, Cx_gain = 0.5}, -- wing tip gain
				{ CLSID = "DIS_PL-8B"  , arg_value = 1.0 },
				{ CLSID = "DIS_SD-10", arg_value = 1.0, Cx_gain = 0.5},
				{ CLSID = "{PLAAF_PL-10E}" , arg_value = 1.0, Cx_gain = 0.5},				
				{ CLSID = "B-8M1 - 20 S-8OFP2" ,arg_value = 1.0, Cx_gain = 0.5},
				{ CLSID = "{ORO57K_S5M_HEFRAG}" ,arg_value = 1.0, Cx_gain = 0.5, attach_point_position = {0.02, -0.14, 0} },				
				{ CLSID = "{F72F47E5-C83A-4B85-96ED-D3E46671EE9A}" ,arg_value = 1.0, Cx_gain = 0.5}, --B-8M1 - 20 S-8KOM
                { CLSID = "{FC56DF80-9B09-44C5-8976-DCFAFF219062}" ,arg_value = 1.0, Cx_gain = 0.5}, --B-13L - 5 S-13 OF
                { CLSID = "{A0648264-4BC0-4EE8-A543-D119F6BA4257}" ,arg_value = 1.0, Cx_gain = 0.5}, --S-25 OFM
				{ CLSID = "{3DFB7320-AB0E-11d7-9897-000476191836}" ,arg_value = 1.0, Cx_gain = 0.5}, -- S-8TsM

                -- Smoke Generator pods
                { CLSID = 'DIS_SMOKE_GENERATOR_R'},
                { CLSID = 'DIS_SMOKE_GENERATOR_G'},
                { CLSID = 'DIS_SMOKE_GENERATOR_B'},
                { CLSID = 'DIS_SMOKE_GENERATOR_W'},
                { CLSID = 'DIS_SMOKE_GENERATOR_Y'},
                { CLSID = 'DIS_SMOKE_GENERATOR_O'},
            }
        ),
        pylon(8, 1, 3.42, -0.611, -0.63,
            {
                use_full_connector_position = true,rotated = {35,0,0}, connector = "str_pnt_008", arg = 316, arg_value = 0
            },
            {

                { CLSID = "DIS_WMD7",arg_value =  0.5, attach_point_position = {-0.10, -0.1, 0.0}},
               -- { CLSID = "{RKL609_L}",arg_value =  0.5 , attach_point_position = {-0.10, -0.1, 0}},				
                { CLSID = "DIS_AKG_DLPOD",arg_value =  0.5, attach_point_position = {-0.10, -0.11, 0.0}},
                { CLSID = "DIS_SPJ_POD",arg_value =  0.5, attach_point_position = {-0.40, 0.08, 0.0}},			
            }
        ),
        pylon(9, 1, 3.42, -0.611,  0.60,
            {
                use_full_connector_position = true,rotated = {35,0,0}, connector = "str_pnt_009", arg = 317, arg_value = 0
            },
            {

                { CLSID = "DIS_WMD7",arg_value =  0.5, attach_point_position = {-0.10, -0.1, 0.0}},
              --  { CLSID = "{RKL609_R}",arg_value =  0.5 , attach_point_position = {-0.10, -0.1, 0}},				
                { CLSID = "DIS_AKG_DLPOD",arg_value =  0.5, attach_point_position = {-0.10, -0.11, 0.0}},
                { CLSID = "DIS_SPJ_POD",arg_value =  0.5, attach_point_position = {-0.40, 0.08, 0.0}},					
            }
        ),			
	
	},
    Tasks = {
        aircraft_task(Intercept), -- 10
        aircraft_task(CAP), -- 11
        --aircraft_task(Nothing), -- 15
        aircraft_task(AFAC), -- 16
        aircraft_task(Reconnaissance), -- 17
        aircraft_task(Escort), -- 18
        aircraft_task(FighterSweep), -- 19
        aircraft_task(SEAD), -- 29
        aircraft_task(AntishipStrike), -- 30
        aircraft_task(CAS), -- 31
        aircraft_task(GroundAttack), -- 32
        aircraft_task(PinpointStrike), -- 33
        aircraft_task(RunwayAttack), -- 34
    },

    DefaultTask = aircraft_task(CAP),

    SFM_Data = {
        aerodynamics = { -- Cx = Cx_0 + Cy^2*B2 +Cy^4*B4
            Cy0        = 0,      -- zero AoA lift coefficient
            Mzalfa     = 5.5,  -- coefficients for pitch agility
            Mzalfadt   = 0.8,    -- coefficients for pitch agility
            kjx        = 4.20,
            kjz        = 0.00125,
            Czbe       = -0.016, -- coefficient, along Z axis (perpendicular), affects yaw, negative value means force orientation in FC coordinate system
            cx_gear    = 0.08,    -- coefficient, drag, gear
            cx_flap    = 0.05,   -- coefficient, drag, full flaps
            cy_flap    = 0.56,    -- coefficient, normal force, lift, flaps
            cx_brk     = 0.12,   -- coefficient, drag, breaks
            table_data = {
                --          M       Cx0      Cya    B      B4  Omxmax  Aldop   Cymax
					{ 0.000,	 0.0165,	0.065,	0.0310*3.3,		 0.19*0.16,	 0.68,	 25.000,	 1.907 },
					{ 0.050, 	 0.0165, 	0.063, 	0.0310*3.3, 	 0.19*0.17,	 0.95, 	 25.000, 	 1.907}, 
					{ 0.100, 	 0.0165, 	0.058, 	0.0310*3.3, 	 0.19*0.18,	 1.20, 	 25.000, 	 1.907 },
					{ 0.200,	 0.0165,	0.057,	0.0295*3.3,		 0.19*0.19,	 2.15,	 25.000,	 1.907 },
					{ 0.300,	 0.0165,	0.056,	0.0295*3.3,		 0.19*0.20,	 2.80,	 25.000,	 1.715 },
					{ 0.400,	 0.0181,	0.055,	0.0280*3.3,		 0.15*0.20,	 3.70, 	 25.000,	 1.524},
					{ 0.500,	 0.0181,	0.055,	0.0250*3.3,		 0.11*0.20,	 4.45, 	 25.000,	 1.524 },
					{ 0.600,	 0.0181,	0.055,	0.0250*3.3,		 0.11*0.20,	 4.55,	 25.000,	 1.426 },
					{ 0.700,	 0.0198,	0.055,	0.0290*3.3,		 0.11*0.20,	 4.55,	 25.000,	 1.377 },
					{ 0.800,	 0.0214,	0.055,	0.0318*3.3,		 0.13*0.20,	 4.50,	 25.000,	 1.410},
					{ 0.850,	 0.0214,	0.055,	0.0348*3.3,		 0.16*0.20,	 4.47,	 25.000,	 1.508 },
					{ 0.900,	 0.0231,	0.055,	0.0370*3.3,		 0.16*0.20,	 4.45,	 25.000,	 1.605 },
																							
					{ 1.000,	 0.0247,	0.053,	0.0400*3.3, 	 0.16*0.20,	 4.10, 	 25.000,	 1.931 },
					{ 1.050,	 0.0264,	0.052,	0.0428*3.3,		 0.16*0.20,	 4.07,	 25.000,	 1.931 },
					{ 1.100,	 0.0264,	0.050, 	0.0459*3.3, 	 0.16*0.20,	 4.05,	 25.000,	 1.931 },
					{ 1.200,	 0.0272,	0.049, 	0.0500*3.3, 	 0.15*0.20,	 4.00, 	 25.000,	 1.630 },
					{ 1.300,	 0.0280,	0.049, 	0.0529*3.3, 	 0.15*0.20,	 3.97,	 25.000,	 1.630 },
					{ 1.500,	 0.0297,	0.049, 	0.0569*3.3, 	 0.14*0.20,	 3.84,	 25.000,	 1.630 },
					{ 1.700,	 0.0330,	0.048, 	0.0600*3.3, 	 0.13*0.20,	 3.76,	 25.000,	 1.304 },
					{ 1.850,	 0.0346,	0.048, 	0.0629*3.3, 	 0.12*0.20,	 3.69,	 25.000,	 1.141 },
					{ 2.000,	 0.0384,	0.048, 	0.0659*3.3, 	 0.12*0.20,	 3.56,	 25.000,	 0.978 },
					{ 2.200,	 0.0390,	0.048, 	0.0689*3.3, 	 0.12*0.20,	 3.45,	 25.000,	 0.978 }, 
																								
					{ 2.400,	 0.3300,	0.090, 	1.149*3.3, 		 1.69*0.20,	 0.70,	 25.000,	 0.400 },
					{ 2.500,	 0.6900,	0.040, 	1.35*3.3,		 1.10*0.20,	 0.70,	 25.000,	 0.400 },
					{ 3.900,	 0.6900,	0.040, 	1.35*3.3,		6.380*0.20,	 0.70,	 25.000, 	 0.400 },
            }, -- end of table_data
        }, -- end of aerodynamics

        engine = {
            Nmg        = 67.5,    -- RPM at idle
            MinRUD     = 0,    -- Min state of the throttle
            MaxRUD     = 1,    -- Max state of the throttle
            MaksRUD    = 0.85,    -- Military power state of the throttle
            ForsRUD    = 0.91,    -- Afterburner state of the throttle
            typeng     = 4,
            hMaxEng    = 19,        -- Max altitude for safe engine operation in km
            dcx_eng    = 0.0144,    -- Engine drag coeficient
            cemax      = 1.24,      -- not used for fuel calulation , only for AI routines to check flight time ( fuel calculation algorithm is built in )
            cefor      = 2.56,      -- not used for fuel calulation , only for AI routines to check flight time ( fuel calculation algorithm is built in )
            dpdh_m     = 2000,      --  altitude coefficient for max thrust (was 6200; 2000 = Deka JF-17 value)
            dpdh_f     = 4200,      --  altitude coefficient for AB thrust (was 9500; 4200 = Deka JF-17 value)
            table_data = {
            --            M     Pmax     Pfor
				[1] =	{0,		50020,	70362.3  * 1.00}, -- 1.05
				[2] =	{0.2,	48071,	71360.3  * 1.00},-- 1.05
				[3] =	{0.4,	48071,	74853.5  * 1.00},-- 1.13
				[4] =	{0.6,	55217,	82338.8  * 1.00},-- 1.19
				[5] =	{0.7,	55217,	94194.3	 * 1.05},-- 1.37
				[6] =	{0.8,	58465,	101989.7 * 1.13},-- 1.32
				[7] =	{0.9,	61063,	107836.3 * 1.23},-- 1.34
				[8] =	{1,		64961,	110434.7 * 1.31},-- 1.35
				[9] =	{1.096,	62363,	111084.3 * 1.37},-- 1.50
				[10] =	{1.2,	55866,	111084.3 * 1.38},-- 1.54
				[11] =	{1.3,	44173,	112383.6 * 1.39},-- 1.56
				[12] =	{1.4,	35728,	114332.4 * 1.40},-- 1.50
				[13] =	{1.6,	36378,	114332.4 * 1.43},-- 1.45
				[14] =	{1.8,	36378,	119529.4 * 1.47},-- 1.54
				[15] =	{2.2,	33780,	112383.6 * 1.50},-- 1.70
				[16] =	{2.35,	27933,	101989.7 * 1.49},-- 1.70
				[17] =	{3.9,	16240,	78367.3 * 1.46},
            }, -- end of table_data
        }, -- end of engine
    },

    fires_pos = {
        [1] = {-3.484, -0.004, -0.149}, -- After maingear, fuselage bottom
        [2] = {-2.518,  0.055,  1.216}, -- Wing inner Left
        [3] = {-2.518,  0.055, -1.216}, -- Wing inner Right
        [4] = {-6.250,  0.525,  0.000}, -- Engine damage big
        [5] = {-6.750,  0.525,  0.000}, -- Engine damage small
        [6] = {-2.346, -0.448,  0.000}, -- Air intake bottom L
        [7] = { 2.346, -0.448,  0.000}, -- Air intake bottom R
    }, -- end of fires_pos

    effects_presets = {
        { effect = 'OVERWING_VAPOR',    file = current_mod_path .. '/Effects/JF-17_overwingVapor.lua', preset = "JF17" },
    },
	Damage = verbose_to_dmg_properties({
		["NOSE_CENTER"]				= {args = {146},	critical_damage = 3},
		["NOSE_BOTTOM"]				= {args = {148},	critical_damage = 3},	-- Inlet	-- arg?

		["COCKPIT"]					= {args = {65},		critical_damage = 1},	-- arg?
		["CABIN_LEFT_SIDE"]			= {args = {298},	critical_damage = 3},	-- arg?
		["CABIN_RIGHT_SIDE"]		= {args = {299},	critical_damage = 3},	-- arg?
		["CABIN_BOTTOM"]			= {args = {152},	critical_damage = 3},	-- arg?
		["WHEEL_F"]					= {args = {135},	critical_damage = 3},	-- arg?

		["FUSELAGE_LEFT_SIDE"]		= {args = {154},	critical_damage = 3},	-- arg?
		["FUSELAGE_RIGHT_SIDE"]		= {args = {153},	critical_damage = 3},	-- arg?
		["FUSELAGE_BOTTOM"]			= {args = {152},	critical_damage = 4},	-- arg?
		["WHEEL_L"]					= {args = {137},	critical_damage = 3},	-- arg?
		["WHEEL_R"]					= {args = {136},	critical_damage = 3},	-- arg?

		["TAIL_LEFT_SIDE"]			= {args = {158},	critical_damage = 3},	-- arg?
		["TAIL_RIGHT_SIDE"]			= {args = {157},	critical_damage = 3},	-- arg?
		["TAIL_BOTTOM"]				= {args = {156},	critical_damage = 3},	-- arg?

		["ENGINE_R"]				= {args = {160},	critical_damage = 2},	-- arg?

		["AIR_BRAKE_L"]				= {args = {183}, critical_damage = 1},		-- arg?
		["AIR_BRAKE_R"]				= {args = {185}, critical_damage = 1},		-- arg?
		
		["WING_L_IN"]				= {args = {225}, 	critical_damage = 5, deps_cells = {"WING_L_CENTER", "WING_L_OUT", "WING_L_PART_IN", "AILERON_L"}},
		["WING_L_CENTER"]			= {args = {224}, 	critical_damage = 4, deps_cells = {"WING_L_OUT", "WING_L_PART_IN", "AILERON_L"}},
		["WING_L_OUT"]				= {args = {223},	critical_damage = 2, deps_cells = {"WING_L_PART_IN"}},
		["AILERON_L"]				= {args = {226},	critical_damage = 3},
		["WING_L_PART_IN"]			= {args = {230},	critical_damage = 2},
		
		["WING_R_IN"]				= {args = {215},	critical_damage = 5, deps_cells = {"WING_R_CENTER", "WING_R_OUT", "WING_R_PART_IN", "AILERON_R"}},
		["WING_R_CENTER"]			= {args = {214},	critical_damage = 4, deps_cells = {"WING_R_OUT", "WING_R_PART_IN", "AILERON_R"}},
		["WING_R_OUT"]				= {args = {213},	critical_damage = 2, deps_cells = {"WING_R_PART_IN"}},
		["AILERON_R"]				= {args = {216},	critical_damage = 3},
		["WING_R_PART_IN"]			= {args = {220},	critical_damage = 2},
		
		["ELEVATOR_L_IN"]			= {args = {240},	critical_damage = 2, deps_cells = {"ELEVATOR_L_OUT"}},
		["ELEVATOR_L_OUT"]			= {args = {239},	critical_damage = 1},
		["ELEVATOR_R_IN"]			= {args = {238},	critical_damage = 2, deps_cells = {"ELEVATOR_R_OUT"}},
		["ELEVATOR_R_OUT"]			= {args = {237},	critical_damage = 1},
		
		["FIN_R_BOTTOM"]			= {args = {243},	critical_damage = 4, deps_cells = {"FIN_R_TOP"}, {"FIN_R_CENTER"}, {"RUDDER_R"}},
		["FIN_R_CENTER"]			= {args = {242},	critical_damage = 3, deps_cells = {"FIN_R_TOP"}, {"RUDDER_R"}},
		["FIN_R_TOP"]				= {args = {241},	critical_damage = 2, deps_cells = {"RUDDER_R"}},
		["RUDDER_R"]				= {args = {247},	critical_damage = 1},
	}),-- end of Damage

    DamageParts =
    {
        [1] = "JF-17-oblomok-wing-L",
        [2] = "JF-17-oblomok-wing-R",
        [3] = "JF-17-oblomok-L-part",
        [4] = "JF-17-oblomok-R-part",
    },

    -- 故障
    Failures = {
        -- power system
        {
            id = 'EMMC_FAILURE_BATTERY_DC1',
            label = _('EMMC_FAILURE_BATTERY_DC1'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_BATTERY_DC2',
            label = _('EMMC_FAILURE_BATTERY_DC2'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_BATTERY_FCS1',
            label = _('EMMC_FAILURE_BATTERY_FCS1'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_BATTERY_FCS2',
            label = _('EMMC_FAILURE_BATTERY_FCS2'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DC_GENERATOR_VOLTAGE_LOW',
            label = _('EMMC_FAILURE_DC_GENERATOR_VOLTAGE_LOW'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DC_GENERATOR_VOLTAGE_HIGH',
            label = _('EMMC_FAILURE_DC_GENERATOR_VOLTAGE_HIGH'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DC_GENERATOR',
            label = _('EMMC_FAILURE_DC_GENERATOR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DC_GENERATOR_CONTROLLER',
            label = _('EMMC_FAILURE_DC_GENERATOR_CONTROLLER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DC_GENERATOR_SUBSYSTEM',
            label = _('EMMC_FAILURE_DC_GENERATOR_SUBSYSTEM'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_AC_GENERATOR_FEED_LINE',
            label = _('EMMC_FAILURE_AC_GENERATOR_FEED_LINE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_AC_GENERATOR_CONTROLLER',
            label = _('EMMC_FAILURE_AC_GENERATOR_CONTROLLER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_AC_GENERATOR',
            label = _('EMMC_FAILURE_AC_GENERATOR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_AC_GENERATOR_SUBSYSTEM',
            label = _('EMMC_FAILURE_AC_GENERATOR_SUBSYSTEM'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_TRU_AC2DC28V',
            label = _('EMMC_FAILURE_TRU_AC2DC28V'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_SCU_AC2AC36V',
            label = _('EMMC_FAILURE_SCU_AC2AC36V'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_SCU_DC2AC36V',
            label = _('EMMC_FAILURE_SCU_DC2AC36V'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_SCU_DC2AC115V',
            label = _('EMMC_FAILURE_SCU_DC2AC115V'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_AC_GROUND',
            label = _('EMMC_FAILURE_AC_GROUND'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- ext light failures
        {
            id = 'FAILURE_EXT_LIGHT_NAV_LEFT',
            label = _('FAILURE_EXT_LIGHT_NAV_LEFT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_EXT_LIGHT_NAV_RIGHT',
            label = _('FAILURE_EXT_LIGHT_NAV_RIGHT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_EXT_LIGHT_NAV_TAIL',
            label = _('FAILURE_EXT_LIGHT_NAV_TAIL'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_EXT_LIGHT_ANTICOL',
            label = _('FAILURE_EXT_LIGHT_ANTICOL'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_EXT_LIGHT_FORMATION_LEFT',
            label = _('FAILURE_EXT_LIGHT_FORMATION_LEFT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_EXT_LIGHT_FORMATION_RIGHT',
            label = _('FAILURE_EXT_LIGHT_FORMATION_RIGHT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_EXT_LIGHT_TAXI',
            label = _('FAILURE_EXT_LIGHT_TAXI'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_EXT_LIGHT_LAND',
            label = _('FAILURE_EXT_LIGHT_LAND'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- Hydro failures
        {
            id = 'FAILURE_HYDRAULICS_EMERGE',
            label = _('FAILURE_HYDRAULICS_EMERGE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_EMERGE_ACCU',
            label = _('FAILURE_HYDRAULICS_EMERGE_ACCU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_1_PUMP',
            label = _('FAILURE_HYDRAULICS_1_PUMP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_1_ACCU',
            label = _('FAILURE_HYDRAULICS_1_ACCU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_1_EXTERNAL_LEAKAGE',
            label = _('FAILURE_HYDRAULICS_1_EXTERNAL_LEAKAGE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_1_EXTERNAL_LEAKAGE_SEVERE',
            label = _('FAILURE_HYDRAULICS_1_EXTERNAL_LEAKAGE_SEVERE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_1_INTERNAL_LEAKAGE',
            label = _('FAILURE_HYDRAULICS_1_INTERNAL_LEAKAGE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_2_PUMP',
            label = _('FAILURE_HYDRAULICS_2_PUMP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_2_ACCU',
            label = _('FAILURE_HYDRAULICS_2_ACCU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_2_EXTERNAL_LEAKAGE',
            label = _('FAILURE_HYDRAULICS_2_EXTERNAL_LEAKAGE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_2_EXTERNAL_LEAKAGE_SEVERE',
            label = _('FAILURE_HYDRAULICS_2_EXTERNAL_LEAKAGE_SEVERE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_HYDRAULICS_2_INTERNAL_LEAKAGE',
            label = _('FAILURE_HYDRAULICS_2_INTERNAL_LEAKAGE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- Oxygen failures
        {
            id = 'OXY_FAILURE_AUTO_100_O2',
            label = _('OXY_FAILURE_AUTO_100_O2'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OXY_FAILURE_AIR_O2_SWITCH',
            label = _('OXY_FAILURE_AIR_O2_SWITCH'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OXY_FAILURE_HIGH_PRESS',
            label = _('OXY_FAILURE_HIGH_PRESS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OXY_FAILURE_L_LEAK',
            label = _('OXY_FAILURE_L_LEAK'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OXY_FAILURE_L_LEAK_SEVERE',
            label = _('OXY_FAILURE_L_LEAK_SEVERE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OXY_FAILURE_R_LEAK',
            label = _('OXY_FAILURE_R_LEAK'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OXY_FAILURE_R_LEAK_SEVERE',
            label = _('OXY_FAILURE_R_LEAK_SEVERE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        ---- Nav related failures
        -- SHARS failure
        {
            id = 'SHARS_FAILURE_SENSOR',
            label = _('SHARS_FAILURE_SENSOR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- INS failure
        {
            id = 'INS_FAILURE_GYRO',
            label = _('INS_FAILURE_GYRO'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_FAILURE_ACC',
            label = _('INS_FAILURE_ACC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_FAILURE_DATA_INVALID',
            label = _('INS_FAILURE_DATA_INVALID'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_FAILURE_ALGNMENT',
            label = _('INS_FAILURE_ALGNMENT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_FAILURE_ALT_INVALID',
            label = _('INS_FAILURE_ALT_INVALID'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_DATA_DEGRADED',
            label = _('INS_DATA_DEGRADED'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_WIND_INVALID',
            label = _('INS_WIND_INVALID'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_FAILURE_GPS_RECEIVER',
            label = _('INS_FAILURE_GPS_RECEIVER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'INS_PU_REJECTED',
            label = _('INS_PU_REJECTED'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- SNS receiver failures
        {
            id = 'SNS_FAILURE_ANTENNA',
            label = _('SNS_FAILURE_ANTENNA'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_SNS_CABLE',
            label = _('SNS_FAILURE_CABLE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SNS_FAILURE_COMPUTER',
            label = _('SNS_FAILURE_COMPUTER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        ---- Defense
        -- RWR failures
        {
            id = 'RWR_FAILURE_ANTENNA_FRONT_LEFT',
            label = _('RWR_FAILURE_ANTENNA_FRONT_LEFT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_ANTENNA_REAR_LEFT',
            label = _('RWR_FAILURE_ANTENNA_REAR_LEFT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_ANTENNA_FRONT_RIGHT',
            label = _('RWR_FAILURE_ANTENNA_FRONT_RIGHT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_ANTENNA_REAR_RIGHT',
            label = _('RWR_FAILURE_ANTENNA_REAR_RIGHT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_RECEIVER_XX1',
            label = _('RWR_FAILURE_RECEIVER_XX1'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_RECEIVER_XX2',
            label = _('RWR_FAILURE_RECEIVER_XX2'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_RECEIVER_XX3',
            label = _('RWR_FAILURE_RECEIVER_XX3'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_DB_NOT_LOADED',
            label = _('RWR_FAILURE_DB_NOT_LOADED'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RWR_FAILURE_COMPUTER',
            label = _('RWR_FAILURE_COMPUTER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- OESP failures
        {
            id = 'OESP_FAILURE_FL_DISP_L',
            label = _('OESP_FAILURE_FL_DISP_L'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OESP_FAILURE_FL_DISP_R',
            label = _('OESP_FAILURE_FL_DISP_R'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OESP_FAILURE_CH_DISP_L',
            label = _('OESP_FAILURE_CH_DISP_L'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OESP_FAILURE_CH_DISP_R',
            label = _('OESP_FAILURE_CH_DISP_R'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OESP_FAILURE_MAWS_L',
            label = _('OESP_FAILURE_MAWS_L'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'OESP_FAILURE_MAWS_R',
            label = _('OESP_FAILURE_MAWS_R'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        ---- Weapon
        -- SMS failures
        {
            id = 'FAILURE_SMS_PYLON_1',
            label = _('FAILURE_SMS_PYLON_1'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_SMS_PYLON_2',
            label = _('FAILURE_SMS_PYLON_2'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_SMS_PYLON_3',
            label = _('FAILURE_SMS_PYLON_3'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_SMS_PYLON_4',
            label = _('FAILURE_SMS_PYLON_4'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_SMS_PYLON_5',
            label = _('FAILURE_SMS_PYLON_5'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_SMS_PYLON_6',
            label = _('FAILURE_SMS_PYLON_6'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'FAILURE_SMS_PYLON_7',
            label = _('FAILURE_SMS_PYLON_7'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        ---- Misc
        -- DTC failures
        {
            id = 'DTC_FAILURE_CARD_BROKEN',
            label = _('DTC_FAILURE_CARD_BROKEN'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'DTC_FAILURE_DATA_CRC',
            label = _('DTC_FAILURE_DATA_CRC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'DTC_FAILURE_DATA_DECIPHER',
            label = _('DTC_FAILURE_DATA_DECIPHER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'DTC_FAILURE_READER_BROKEN',
            label = _('DTC_FAILURE_READER_BROKEN'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- radar
        {
            id = 'RDR_FAILURE_ARRAY',
            label = _('RDR_FAILURE_ARRAY'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_PEDESTAL',
            label = _('RDR_FAILURE_PEDESTAL'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_SERVOLOOP',
            label = _('RDR_FAILURE_SERVOLOOP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_RX_FRONT_END',
            label = _('RDR_FAILURE_RX_FRONT_END'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_RECEIVER',
            label = _('RDR_FAILURE_RECEIVER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_TRANSMITTER',
            label = _('RDR_FAILURE_TRANSMITTER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_PROCESSOR',
            label = _('RDR_FAILURE_PROCESSOR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_ANTENNA_DEGRATION',
            label = _('RDR_FAILURE_ANTENNA_DEGRATION'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_RX_FRONT_END_DEGRATION',
            label = _('RDR_FAILURE_RX_FRONT_END_DEGRATION'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_RECEIVER_DEGRATION',
            label = _('RDR_FAILURE_RECEIVER_DEGRATION'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_TRANSMITTER_DEGRATION',
            label = _('RDR_FAILURE_TRANSMITTER_DEGRATION'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_PROCESSOR_DEGRATION',
            label = _('RDR_FAILURE_PROCESSOR_DEGRATION'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_TRANSMITTER_OVERHEAT',
            label = _('RDR_FAILURE_TRANSMITTER_OVERHEAT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_PROCESSOR_OVERHEAT',
            label = _('RDR_FAILURE_PROCESSOR_OVERHEAT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_SERVO_OVERHEAT',
            label = _('RDR_FAILURE_SERVO_OVERHEAT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_PREESURIZATION',
            label = _('RDR_FAILURE_PREESURIZATION'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'RDR_FAILURE_DEGRATED_PERFORMANCE',
            label = _('RDR_FAILURE_DEGRATED_PERFORMANCE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- WCS
        {
            id = 'MWMMC_FAILURE',
            label = _('MWMMC_FAILURE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_CPU',
            label = _('MWMMC_FAILURE_CPU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_IOC',
            label = _('MWMMC_FAILURE_IOC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_MBI',
            label = _('MWMMC_FAILURE_MBI'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_AVI',
            label = _('MWMMC_FAILURE_AVI'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_DMP',
            label = _('MWMMC_FAILURE_DMP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_PS',
            label = _('MWMMC_FAILURE_PS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_EMMC',
            label = _('MWMMC_FAILURE_1553B_EMMC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_FCS',
            label = _('MWMMC_FAILURE_1553B_FCS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_IFF',
            label = _('MWMMC_FAILURE_1553B_IFF'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_ILS',
            label = _('MWMMC_FAILURE_1553B_ILS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_INS',
            label = _('MWMMC_FAILURE_1553B_INS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_LMFCD',
            label = _('MWMMC_FAILURE_1553B_LMFCD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_CMFCD',
            label = _('MWMMC_FAILURE_1553B_CMFCD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_RMFCD',
            label = _('MWMMC_FAILURE_1553B_RMFCD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_RDR',
            label = _('MWMMC_FAILURE_1553B_RDR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_OESP',
            label = _('MWMMC_FAILURE_1553B_OESP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_RALT',
            label = _('MWMMC_FAILURE_1553B_RALT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_RWR',
            label = _('MWMMC_FAILURE_1553B_RWR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_SAIU',
            label = _('MWMMC_FAILURE_1553B_SAIU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_HUD',
            label = _('MWMMC_FAILURE_1553B_HUD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_SPJ',
            label = _('MWMMC_FAILURE_1553B_SPJ'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'MWMMC_FAILURE_1553B_TACAN',
            label = _('MWMMC_FAILURE_1553B_TACAN'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE',
            label = _('SWMMC_FAILURE'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_CPU',
            label = _('SWMMC_FAILURE_CPU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_IOC',
            label = _('SWMMC_FAILURE_IOC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_MBI',
            label = _('SWMMC_FAILURE_MBI'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_AVI',
            label = _('SWMMC_FAILURE_AVI'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_DMP',
            label = _('SWMMC_FAILURE_DMP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_PS',
            label = _('SWMMC_FAILURE_PS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_CTVS',
            label = _('SWMMC_FAILURE_CTVS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_HUD',
            label = _('SWMMC_FAILURE_HUD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_LMFCD',
            label = _('SWMMC_FAILURE_LMFCD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_CMFCD',
            label = _('SWMMC_FAILURE_CMFCD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_RMFCD',
            label = _('SWMMC_FAILURE_RMFCD'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_AAP_NO_RS422_COMM',
            label = _('SWMMC_AAP_NO_RS422_COMM'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_AAP',
            label = _('SWMMC_FAILURE_AAP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_DVR_NO_RS422_COMM',
            label = _('SWMMC_DVR_NO_RS422_COMM'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_DVR',
            label = _('SWMMC_FAILURE_DVR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_CSU_NO_RS422_COMM',
            label = _('SWMMC_CSU_NO_RS422_COMM'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'SWMMC_FAILURE_CSU',
            label = _('SWMMC_FAILURE_CSU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        ---- EMMC MISC
        {
            id = 'EMMC_FAILURE_DADS',
            label = _('EMMC_FAILURE_DADS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_LANDING_GEAR',
            label = _('EMMC_FAILURE_LANDING_GEAR'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_FUEL_LOW_LEVEL',
            label = _('EMMC_FAILURE_FUEL_LOW_LEVEL'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_FUEL_START_PUMP',
            label = _('EMMC_FAILURE_FUEL_START_PUMP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_FUEL_LOWER_PUMP',
            label = _('EMMC_FAILURE_FUEL_LOWER_PUMP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_FUEL_UPPER_PUMP',
            label = _('EMMC_FAILURE_FUEL_UPPER_PUMP'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_CANOPY_UNLOCK',
            label = _('EMMC_FAILURE_CANOPY_UNLOCK'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_COCKPIT_PRESSURE_LOW',
            label = _('EMMC_FAILURE_COCKPIT_PRESSURE_LOW'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_TRU',
            label = _('EMMC_FAILURE_TRU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_LWC',
            label = _('EMMC_FAILURE_LWC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_EMMC',
            label = _('EMMC_FAILURE_EMMC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_PROBES_HEATING',
            label = _('EMMC_FAILURE_PROBES_HEATING'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_STATIC_INVERTER',
            label = _('EMMC_FAILURE_STATIC_INVERTER'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_ECS_OFF',
            label = _('EMMC_FAILURE_ECS_OFF'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_ELECT_EQUIP_HOT',
            label = _('EMMC_FAILURE_ELECT_EQUIP_HOT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_SHARS',
            label = _('EMMC_FAILURE_SHARS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_BAU',
            label = _('EMMC_FAILURE_BAU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DADS_RPTU',
            label = _('EMMC_FAILURE_DADS_RPTU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DADS_LPTU',
            label = _('EMMC_FAILURE_DADS_LPTU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'EMMC_FAILURE_DADS_MPTU',
            label = _('EMMC_FAILURE_DADS_MPTU'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },

        -- CNI
        {
            id = 'CNI_FAILURE_COM1',
            label = _('CNI_FAILURE_COM1'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_COM1_SECOS',
            label = _('CNI_FAILURE_COM1_SECOS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_COM2',
            label = _('CNI_FAILURE_COM2'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_COM2_SECOS',
            label = _('CNI_FAILURE_COM2_SECOS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_TACAN',
            label = _('CNI_FAILURE_TACAN'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_ILS',
            label = _('CNI_FAILURE_ILS'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_IFF_TX',
            label = _('CNI_FAILURE_IFF_TX'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_IFF_RX',
            label = _('CNI_FAILURE_IFF_RX'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        {
            id = 'CNI_FAILURE_RALT',
            label = _('CNI_FAILURE_RALT'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        -- ZCP
        {
            id = 'ZCP_FAILURE_MALFUNC',
            label = _('ZCP_FAILURE_MALFUNC'),
            enable = false, hh = 0, mm = 0, mmint = 1, prob = 100
        },
        { id = 'FCS_FAILURE_COMP_1', label = _('FCS_FAILURE_COMP_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_COMP_2', label = _('FCS_FAILURE_COMP_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_COMP_3', label = _('FCS_FAILURE_COMP_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_COMP_4', label = _('FCS_FAILURE_COMP_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_L_ELEVATOR_ELEC_A', label = _('FCS_FAILURE_L_ELEVATOR_ELEC_A'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_L_ELEVATOR_ELEC_B', label = _('FCS_FAILURE_L_ELEVATOR_ELEC_B'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_L_ELEVATOR_ELEC_C', label = _('FCS_FAILURE_L_ELEVATOR_ELEC_C'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_L_ELEVATOR_ELEC_D', label = _('FCS_FAILURE_L_ELEVATOR_ELEC_D'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_R_ELEVATOR_ELEC_A', label = _('FCS_FAILURE_R_ELEVATOR_ELEC_A'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_R_ELEVATOR_ELEC_B', label = _('FCS_FAILURE_R_ELEVATOR_ELEC_B'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_R_ELEVATOR_ELEC_C', label = _('FCS_FAILURE_R_ELEVATOR_ELEC_C'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_R_ELEVATOR_ELEC_D', label = _('FCS_FAILURE_R_ELEVATOR_ELEC_D'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_L_ELEVATOR_HYD_1', label = _('FCS_FAILURE_L_ELEVATOR_HYD_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_L_ELEVATOR_HYD_2', label = _('FCS_FAILURE_L_ELEVATOR_HYD_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_R_ELEVATOR_HYD_1', label = _('FCS_FAILURE_R_ELEVATOR_HYD_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_R_ELEVATOR_HYD_2', label = _('FCS_FAILURE_R_ELEVATOR_HYD_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_ELEC_SERVO_1', label = _('FCS_FAILURE_ROLL_ELEC_SERVO_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_ELEC_SERVO_2', label = _('FCS_FAILURE_ROLL_ELEC_SERVO_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_ELEC_SERVO_1', label = _('FCS_FAILURE_YAW_ELEC_SERVO_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_ELEC_SERVO_2', label = _('FCS_FAILURE_YAW_ELEC_SERVO_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_RATE_GYRO_1', label = _('FCS_FAILURE_PITCH_RATE_GYRO_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_RATE_GYRO_2', label = _('FCS_FAILURE_PITCH_RATE_GYRO_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_RATE_GYRO_3', label = _('FCS_FAILURE_PITCH_RATE_GYRO_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_RATE_GYRO_4', label = _('FCS_FAILURE_PITCH_RATE_GYRO_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_RATE_GYRO_1', label = _('FCS_FAILURE_ROLL_RATE_GYRO_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_RATE_GYRO_2', label = _('FCS_FAILURE_ROLL_RATE_GYRO_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_RATE_GYRO_1', label = _('FCS_FAILURE_YAW_RATE_GYRO_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_RATE_GYRO_2', label = _('FCS_FAILURE_YAW_RATE_GYRO_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_NZ_SENSOR_1', label = _('FCS_FAILURE_NZ_SENSOR_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_NZ_SENSOR_2', label = _('FCS_FAILURE_NZ_SENSOR_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_NZ_SENSOR_3', label = _('FCS_FAILURE_NZ_SENSOR_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_NZ_SENSOR_4', label = _('FCS_FAILURE_NZ_SENSOR_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_NY_SENSOR_1', label = _('FCS_FAILURE_NY_SENSOR_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_NY_SENSOR_2', label = _('FCS_FAILURE_NY_SENSOR_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_LVDT_1', label = _('FCS_FAILURE_PITCH_LVDT_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_LVDT_2', label = _('FCS_FAILURE_PITCH_LVDT_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_LVDT_3', label = _('FCS_FAILURE_PITCH_LVDT_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_PITCH_LVDT_4', label = _('FCS_FAILURE_PITCH_LVDT_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_LVDT_1', label = _('FCS_FAILURE_ROLL_LVDT_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_LVDT_2', label = _('FCS_FAILURE_ROLL_LVDT_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_LVDT_1', label = _('FCS_FAILURE_YAW_LVDT_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_LVDT_2', label = _('FCS_FAILURE_YAW_LVDT_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_AOA_SENSOR_1', label = _('FCS_FAILURE_AOA_SENSOR_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_AOA_SENSOR_2', label = _('FCS_FAILURE_AOA_SENSOR_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_AOA_SENSOR_3', label = _('FCS_FAILURE_AOA_SENSOR_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_Q_SENSOR_1', label = _('FCS_FAILURE_Q_SENSOR_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_Q_SENSOR_2', label = _('FCS_FAILURE_Q_SENSOR_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_Q_SENSOR_3', label = _('FCS_FAILURE_Q_SENSOR_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_Q_SENSOR_4', label = _('FCS_FAILURE_Q_SENSOR_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_P_SENSOR_1', label = _('FCS_FAILURE_P_SENSOR_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_P_SENSOR_2', label = _('FCS_FAILURE_P_SENSOR_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_P_SENSOR_3', label = _('FCS_FAILURE_P_SENSOR_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_P_SENSOR_4', label = _('FCS_FAILURE_P_SENSOR_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_AUGD_1', label = _('FCS_FAILURE_ROLL_AUGD_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_ROLL_AUGD_2', label = _('FCS_FAILURE_ROLL_AUGD_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_AUGD_1', label = _('FCS_FAILURE_YAW_AUGD_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_YAW_AUGD_2', label = _('FCS_FAILURE_YAW_AUGD_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_EFCS_1', label = _('FCS_FAILURE_EFCS_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_EFCS_2', label = _('FCS_FAILURE_EFCS_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_WOW_1', label = _('FCS_FAILURE_WOW_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_WOW_2', label = _('FCS_FAILURE_WOW_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_WOW_3', label = _('FCS_FAILURE_WOW_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_WOW_4', label = _('FCS_FAILURE_WOW_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_LG_1', label = _('FCS_FAILURE_LG_1'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_LG_2', label = _('FCS_FAILURE_LG_2'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_LG_3', label = _('FCS_FAILURE_LG_3'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'FCS_FAILURE_LG_4', label = _('FCS_FAILURE_LG_4'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },

        { id = 'ENGINE_FAILURE_AB_IGNITION_UNIT', label = _('ENGINE_FAILURE_AB_IGNITION_UNIT'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_APD88_STARTER', label = _('ENGINE_FAILURE_APD88_STARTER'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_N1_COMPRESSOR', label = _('ENGINE_FAILURE_N1_COMPRESSOR'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_N2_COMPRESSOR', label = _('ENGINE_FAILURE_N2_COMPRESSOR'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_N1_TURBINE', label = _('ENGINE_FAILURE_N1_TURBINE'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_N2_TURBINE', label = _('ENGINE_FAILURE_N2_TURBINE'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_COMBUSTOR', label = _('ENGINE_FAILURE_COMBUSTOR'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_NOZZLE_CONTROLLER', label = _('ENGINE_FAILURE_NOZZLE_CONTROLLER'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
        { id = 'ENGINE_FAILURE_DEEC', label = _('ENGINE_FAILURE_DEEC'), enable = false, hh = 0, mm = 0, mmint = 1, prob = 100 },
    },

		-- lights_data
	
    lights_data = {
        typename = 'collection',
        lights = {
            [WOLALIGHT_SPOTS] = { -- spot/landing
                typename = 'collection',
                lights   = {
                    {
                        typename = 'argumentlight',
                        argument = 208,
                    },
                    {
                        typename = 'argumentlight',
                        argument = 210,
                    },
                    {
                        typename = 'argumentlight',
                        argument = 211,
                    },
                },
            },
            [WOLALIGHT_NAVLIGHTS] = {

            },
            [WOLALIGHT_FORMATION_LIGHTS] = {
                typename = 'collection',
                lights   = {
                    { -- left wing
                        typename  = 'argumentlight', -- 'argumentlight',
                        argument  = 200,
                    },
                    { -- right wing
                        typename  = 'argumentlight', -- 'argumentlight',
                        argument  = 201,
                    },
                },
            },
            [WOLALIGHT_TIPS_LIGHTS] = {

            },
            [WOLALIGHT_TAXI_LIGHTS] = {
                typename = 'collection',
                lights   = {
                    {
                        typename = 'argumentlight',
                        argument = 209,
                    },
                    {
                        typename = 'argumentlight',
                        argument = 210,
                    },
                    {
                        typename = 'argumentlight',
                        argument = 211,
                    },
                    {
                        typename = 'argumentlight',
                        argument = 208,
                    },					
                },
            },
            -- customized
        [WOLALIGHT_CUSTOM_NAV] = {
            typename = "Collection",
            lights = {
                [1] = {
                    typename = "collection",
                    lights = {
                        {
                            typename = "Spot", connector = "BANO_0", argument = 190,
                            proto = lamp_prototypes.ANO_3_Kr,
                        },
                        {
                            typename = "Spot", connector = "BANO_1", argument = 191,
                            proto = lamp_prototypes.ANO_3_Zl,
                        },
                        {
                            typename = "Spot", connector = "BANO_2", argument = 192,
                            proto = lamp_prototypes.ANO_3_Bl,
                        },
                    },
                },
            },
        },
            [WOLALIGHT_BEACONS] = {
                typename = 'collection',
                lights   = {
                    {
                        typename = 'argumentlight',
                        argument = 802,
                    },
                    {
                        typename = 'argumentlight',
                        argument = 193,
                    },					
                }
            },
            [WOLALIGHT_STROBES] = {
                typename = 'collection',
                lights   = {
                    {
                        typename = 'argumentlight',
                        argument = 83,
                    },					
                }
            },			
        }, -- end of lights_data.lights
    }, -- end lights_data
}

add_aircraft(JF_17)


local PL10E_mass = 84.46
local pylon_dual_mass = 130.0
local PL10E = {
		
	category     = CAT_AIR_TO_AIR,
    Name         = 'PL-10E_ByJ10C', 
	user_name		= _("PL-10E"),
	display_name = _('PL-10E AAM'),
    wsTypeOfWeapon  = {4,4,7,WSTYPE_PLACEHOLDER},
	Escort = 0,
    Head_Type = 1,
	sigma = {2, 2, 2},
    M = PL10E_mass,
    H_max = 18000.0,
    H_min = -1,
    Diam = 127.0,
    Cx_pil = 1.03,
    D_max = 11000.0,
    D_min = 200.0,
    Head_Form = 0,
    Life_Time = 60.0,
    Nr_max = 55,
    v_min = 140.0,
    v_mid = 350.0,
    Mach_max = 2.7,
    t_b = 0.0,
    t_acc = 5.0,
    t_marsh = 0.0,
    Range_max = 14000.0,
    H_min_t = 1.0,
    Fi_start = 1.57,
    Fi_rak = 3.14152,
    Fi_excort = 1.57,
    Fi_search = 0.09,
    OmViz_max = 1.10,
    warhead = predefined_warhead("AIM_9"),
    exhaust = { 0.7, 0.7, 0.7, 0.08 },
    X_back = -1.6,
    Y_back = 0.0,
    Z_back = 0.0,
    Reflection = 0.03,
    KillDistance = 7.0,
	--seeker sensivity params
	SeekerSensivityDistance = 25000, -- The range of target with IR value = 1. In meters. In forward hemisphere.
	ccm_k0 = 0.2,  -- Counter Countermeasures Probability Factor. Value = 0 - missile has absolutely resistance to countermeasures. Default = 1 (medium probability)
	SeekerCooled = true, -- True is cooled seeker and false is not cooled seeker.
	x_wing_anim = -1,
	PN_gain = 6,

	shape_table_data =
	{
		{
			name	 = "PL-10E_ByJ10C",
			file	 = "PL-10E_ByJ10C",
			life	 = 1,
			fire	 = { 0, 1},
        	username = "PL-10E_ByJ10C",
			index = WSTYPE_PLACEHOLDER,
		},
	},
		
	ModelData = {   58 ,  -- model params count
		0.35 ,   -- characteristic square (характеристическая площадь)
		
		-- параметры зависимости Сx
		0.04 , -- Cx_k0 планка Сx0 на дозвуке ( M << 1)
		0.08 , -- Cx_k1 высота пика волнового кризиса
		0.02 , -- Cx_k2 крутизна фронта на подходе к волновому кризису
		0.05, -- Cx_k3 планка Cx0 на сверхзвуке ( M >> 1)
		1.2 , -- Cx_k4 крутизна спада за волновым кризисом 
		1.0 , -- коэффициент отвала поляры (пропорционально sqrt (M^2-1))
		
		-- параметры зависимости Cy
		1.2 , -- Cy_k0 планка Сy0 на дозвуке ( M << 1)
		0.8	 , -- Cy_k1 планка Cy0 на сверхзвуке ( M >> 1)
		1.0  , -- Cy_k2 крутизна спада(фронта) за волновым кризисом  
		
		0.5, -- 7 Alfa_max  максимальный балансировачный угол, радианы
		0.8, -- Alfa_max by trust vectoring
		
		-- Engine data. Time, fuel flow, thrust.	
		--	t_statr		t_b		t_accel		t_march		t_inertial		t_break		t_end			-- Stage
		-1.0,		   -1.0,	5.0,  		0.0,		0.0,			0.0,		1.0e9,         -- time of stage, sec
		0.0,		    0.0,	5.44,		0.0,		0.0,			0.0,		0.0,           -- fuel flow rate in second, kg/sec(секундный расход массы топлива кг/сек)
		0.0,		    0.0,	12802.0,	0.0,	    0.0,			0.0,		0.0,           -- thrust, newtons
		
		1.0e9, -- таймер самоликвидации, сек
		60.0, -- время работы энергосистемы, сек
		0, -- абсолютная высота самоликвидации, м
		0.3, -- время задержки включения управления (маневр отлета, безопасности), сек
		1.0e9, -- дальность до цели в момент пуска, при превышении которой ракета выполняется маневр "горка", м
		1.0e9, -- дальность до цели, при которой маневр "горка" завершается и ракета переходит на чистую пропорциональную навигацию (должен быть больше или равен предыдущему параметру), м 
		0.0,  -- синус угла возвышения траектории набора горки
		30.0, -- продольное ускорения взведения взрывателя
		0.0, -- модуль скорости сообщаймый катапультным устройством, вышибным зарядом и тд
		2.2, -- характеристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K0
		1.0, -- характеристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K1
		1.0, -- характеристика системы САУ-РАКЕТА,  полоса пропускания контура управления
		-- ЗРП. Данные для рассчета дальностей пуска (индикация на прицеле)
		9.0, -- производная дальности по скорости носителя на высоте 1км, ППС
		-13.0, -- производная дальности по скорости цели на высоте 1км, ЗПС
		-2.1, -- производная по высоте производной дальности по скорости цели, ЗПС
		15500.0, -- дальность ракурс 180 град(навстречу), Н=5000м, V=900км/ч, м
		5500.0, -- дальность ракурс 0(в догон) град, Н=5000м, V=900км/ч, м 
		27000.0, -- дальность ракурс 180(навстречу) град, Н=10000м, V=900км/ч, м
		10000.0,  -- дальность ракурс 0(в догон) град, Н=10000м, V=900км/ч, м
		10500.0, -- дальность ракурс 180(навстречу) град, Н=1000м,  V=900км/ч, м
		3500.0, -- дальность ракурс 0(в догон) град, Н=1000м, V=900км/ч, м
		2500.0, -- смещение назад отнсительно нуля задней точки зоны достижимости
		0.55, -- процент гарантированной дальности от дальности в ППС на высоте 1км
		-0.01, -- производная процента гарантированной дальности в ППС по высоте
		0.5, -- Изменение коэффициентов наклона кривой в верхнюю и нижнюю полусферы от высоты носителя.
	},
}


declare_weapon(PL10E) 

declare_loadout({
	category		=	CAT_AIR_TO_AIR,
	CLSID			= 	"{PLAAF_PL-10E}",
	Picture	=	"PL-10E.png",
	wsTypeOfWeapon	=	PL10E.wsTypeOfWeapon,
	displayName	=	_("PL-10E AAM"),
	attribute	=	{4,	4,	32,	WSTYPE_PLACEHOLDER},
	Count			=	1,
	Weight			=	PL10E_mass,
	Elements	=	
	{
		{
		
			ShapeName	=	"PL-10E_ByJ10C",
			Position	=	{0,	0,	0}
		},
	}, -- end of Elements
})

local PL15_mass = 210.0

PL_15_AA = {
	category        = CAT_AIR_TO_AIR,
    name            = 'J10C_PL_15',
    model           = 'PL-15_ByJ10C',
    user_name       = _("J10C_PL_15"),
    wsTypeOfWeapon  = {4,4,7,WSTYPE_PLACEHOLDER},
    mass            = PL15_mass,

    Escort          = 0,
    Head_Type       = 2,
    sigma           = {5, 5, 5},
    M               = PL15_mass,
    H_max           = 25000.0,
    H_min           = -1.0,
    Diam            = 203.0,
    Cx_pil          = 2.2,
    D_max           = 220000.0,--DLZ的最大射程
    D_min           = 1000.0,--DLZ的最小射程
    Head_Form       = 1,
    Life_Time       = 120.0,
    Nr_max          = 30,
    v_min           = 140.0,
    v_mid           = 1200.0,
    Mach_max        = 4.0,
    t_b             = 0.0,
    t_acc           = 6.0,
    t_marsh         = 4.0,
    Range_max       = 220000.0,
    H_min_t         = 3.0,
    Fi_start        = 0.5,
    Fi_rak          = 3.14152,
    Fi_excort       = 1.05,
    Fi_search       = 1.05,
    OmViz_max       = 0.52,
    exhaust         = { 1.0, 1.0, 1.0, 0.8 },
    X_back          = -1.74,
    Y_back          = 0.0,
    Z_back          = 0.0,
    Reflection      = 0.045,
    KillDistance    = 11.0,

    warhead         = enhanced_a2a_warhead(24, 203),
    warhead_air     = enhanced_a2a_warhead(24, 203),

    shape_table_data = {
		{
			name = "J10C_PL_15", 
			file = "PL-15_ByJ10C", 
			life = 1, 
			fire = {0, 1}, 
			username = "J10C_PL_15",
			index = WSTYPE_PLACEHOLDER
		}
	},

    PN_coeffs = { 4,                 -- Number of Entries
                  12000.0, 1.00,
                  18000.0, 0.75,
                  30000.0, 0.50,     -- Less 5 km to target Pn = 1
                  48000.0, 0.20,     -- Between 15 and 5 km  to target, Pn smoothly changes from 0.4 to 1.0. Longer then 15 km Pn = 0.4.
                },

    supersonic_A_coef_skew = 0.1, -- slope of the direct polarity factor of the polar on supersonic
    nozzle_exit_area       = 0.01219, -- the nozzle exit area

    class_name      = 'wAmmunitionSelfHoming',
    scheme          = 'aa_missile_amraam2', -- was 'aa_missile_amraam' (no loft)

    controller = {
        boost_start = 0.5,
        march_start = 48.5,--30.5 二级发动机点火时间√
    },

    boost = {
        impulse                             = 242,--比冲√
        fuel_mass                           = 70.6,--燃料质量√
        work_time                           = 15.0,--发动机工作时间√
        nozzle_position                     = {{-1.94, 0, 0}},--发动机喷口位置
        nozzle_orientationXYZ               = {{0.0, 0.0, 0.0}},--发动机喷口方向
        nozzle_exit_area                    = 0.01219,--发动机喷口面积
        tail_width                          = 0.4,--导弹尾部弹径
        smoke_color                         = {1.0, 1.0, 1.0},--动力段尾烟色
        smoke_transparency                  = 0.5,--烟透明度
        custom_smoke_dissipation_factor     = 0.2,--消散因子速度
    },

    march = {
        impulse                             = 236,
        fuel_mass                           = 30.2,
        work_time                           = 18.0,
        nozzle_position                     = {{-1.74, 0, 0}},
        nozzle_orientationXYZ               = {{0.0, 0.0, 0.0}},
        nozzle_exit_area                    = 0.01219,
        tail_width                          = 0.4,
        smoke_color                         = {1.0, 1.0, 1.0},
        smoke_transparency                  = 0.5,
        custom_smoke_dissipation_factor     = 0.2,
    },

    fm = {--加减速性
        mass                = PL15_mass,
        caliber             = 0.203,
        wind_sigma          = 0.0,
        wind_time           = 0.0,
        tail_first          = 0,
        fins_part_val       = 0,
        rotated_fins_inp    = 0,
        delta_max           = math.rad(20),
        draw_fins_conv      = {math.rad(90),1,1},
        L                   = 0.203,
        S                   = 0.0324,
        Ix                  = 1.5,
        Iy                  = 190,
        Iz                  = 190,

        Mxd                 = 0.1 * 57.3,
        Mxw                 = -15.8,

        table_scale         = 0.2,
        table_degree_values = 1,
        -- Mach   | 0.0        0.2        0.4        0.6        0.8         1.0        1.2         1.4         1.6          1.8          2.0          2.2         2.4         2.6         2.8         3.0         3.2         3.4         3.6         3.8         4.0         4.2         4.4         4.6         4.8         5.0 |
        Cx0 = {    0.4727,    0.4727,    0.4727,    0.4727,    0.4838,    0.7609,     0.8869,     0.86198,    0.81793,     0.76899,     0.72481,     0.68476,    0.64836,    0.61529,    0.58515,    0.55744,    0.53195,    0.50829,    0.48624,    0.46561,    0.4461,     0.42772,    0.41035,    0.3941,     0.37898,    0.366    },
        CxB = {    0.021,     0.021,     0.021,     0.021,     0.021,     0.138,      0.153,      0.146,      0.1382,      0.1272,      0.1167,      0.1073,     0.0987,     0.0909,     0.0837,     0.077,      0.0708,     0.065,      0.0595,     0.0544,     0.0495,     0.0449,     0.0406,     0.0364,     0.0324,     0.0286    },--波阻
        K1  = {    0.00264,   0.00264,   0.00264,   0.00264,   0.00264,   0.00264,    0.0022,     0.001873,   0.0016435,   0.0014752,   0.0013448,   0.0012436,  0.0011534,  0.0010742,  0.0010149,  0.0009484,  0.0009016,  0.0008476,  0.000795,   0.0007529,  0.0007122,  0.0006727,  0.0006343,  0.0006058,  0.0005781,  0.00056    },
        K2  = {    -0.00257,  -0.00257,  -0.00257,  -0.00257,  -0.00257,  -0.00265,   -0.002274,  -0.002034,  -0.0018241,  -0.0016225,  -0.0014468,  -0.001275,  -0.0011248, -0.0009777, -0.0008514, -0.0007274, -0.0006236, -0.0005217, -0.0004393, -0.0003584, -0.0002968, -0.0002363, -0.0001949, -0.0001546, -0.0001335, -0.000114    },
        Cya = {    0.3207,    0.3207,    0.3207,    0.3207,    0.3381,    0.4226,     0.4651,     0.5049,     0.5175,      0.5033,      0.4919,      0.4815,     0.4729,     0.4653,     0.4586,     0.4528,     0.4479,     0.444,      0.441,      0.4371,     0.4341,     0.4321,     0.43,       0.4271,     0.426,      0.424    },
        Cza = {    0.3207,    0.3207,    0.3207,    0.3207,    0.3381,    0.4226,     0.4651,     0.5049,     0.5175,      0.5033,      0.4919,      0.4815,     0.4729,     0.4653,     0.4586,     0.4528,     0.4479,     0.444,      0.441,      0.4371,     0.4341,     0.4321,     0.43,       0.4271,     0.426,      0.424    },
        Mya = {    -0.7724,   -0.7724,   -0.7724,   -0.7724,   -0.8442,   -1.0226,    -0.9581,    -0.85133,   -0.7413,     -0.59726,    -0.49729,    -0.42745,   -0.37784,   -0.3414,    -0.31341,   -0.29077,   -0.27141,   -0.25428,   -0.23854,   -0.22399,   -0.21035,   -0.19771,   -0.18616,   -0.1758,    -0.16696,   -0.16075    },
        Mza = {    -0.7724,   -0.7724,   -0.7724,   -0.7724,   -0.8442,   -1.0226,    -0.9581,    -0.85133,   -0.7413,     -0.59726,    -0.49729,    -0.42745,   -0.37784,   -0.3414,    -0.31341,   -0.29077,   -0.27141,   -0.25428,   -0.23854,   -0.22399,   -0.21035,   -0.19771,   -0.18616,   -0.1758,    -0.16696,   -0.16075    },
        Myw = {    -9.55874,  -9.55874,  -9.55874,  -9.55874,  -9.81248,  -12.17459,  -10.86314,  -10.80419,  -10.7503,    -10.67431,   -10.57881,   -10.46632,  -10.33913,  -10.19945,  -10.04929,  -9.89055,   -9.72493,   -9.55397,   -9.37918,   -9.20172,   -9.02292,   -8.84372,   -8.66508,   -8.48791,   -8.31347,   -8.14394    },
        Mzw = {    -9.55874,  -9.55874,  -9.55874,  -9.55874,  -9.81248,  -12.17459,  -10.86314,  -10.80419,  -10.7503,    -10.67431,   -10.57881,   -10.46632,  -10.33913,  -10.19945,  -10.04929,  -9.89055,   -9.72493,   -9.55397,   -9.37918,   -9.20172,   -9.02292,   -8.84372,   -8.66508,   -8.48791,   -8.31347,   -8.14394    },
        A1trim = { 27.6,      27.6,      27.6,      27.6,      27.55,     30.38,      31.982,     32.774,     33.234,      33.561,      33.829,      34.07,      34.286,     34.491,     34.687,     34.875,     35.056,     35.232,     35.401,     35.564,     35.721,     35.871,     36.015,     36.151,     36.279,     36.4    },
        A2trim = { 27.6,      27.6,      27.6,      27.6,      27.55,     30.38,      31.982,     32.774,     33.234,      33.561,      33.829,      34.07,      34.286,     34.491,     34.687,     34.875,     35.056,     35.232,     35.401,     35.564,     35.721,     35.871,     36.015,     36.151,     36.279,     36.4    },


        model_roll = math.rad(45),
        fins_stall = 1,
    },

    seeker = {
        delay                       = 1.5,
        op_time                     = 300,
        FOV                         = math.rad(120),
        max_w_LOS                   = math.rad(30),
        sens_near_dist              = 100,
        sens_far_dist               = 60000,
        ccm_k0                      = 0.12,
        aim_sigma                   = 3.5,
        height_error_k              = 20,
        height_error_max_vel        = 50,
        height_error_max_h          = 300,
        hoj                         = 1,
        rad_correction              = 1,
        active_radar_lock_dist      = 60000.0,
        active_dist_trig_by_default = 1,
    },
    sensor = { -- used by aa_missile_amraam2 instead of seeker
        delay                       = 1.5,
        op_time                     = 300,
        FOV                         = math.rad(30),
        max_w_LOS                   = math.rad(90),
        sens_near_dist              = 100,
        sens_far_dist               = 60000,
        ccm_k0                      = 0.12,
        aim_sigma                   = 3.5,
        height_error_k              = 20,
        height_error_max_vel        = 50,
        height_error_max_h          = 300,
        hoj                         = 1,
        active_radar_lock_dist      = 60000.0,
        active_dist_trig_by_default = 1,
    },
    WCSE = {
        uplink_delay = 0.5,--0.5
        update_period = 0.5, --0.5
        ecm_burn_thru_rng = 35000,
        quant_steps  = 440, --240
    },
    INS = {
        op_time 			= 220,
        --dt 					= 0,
        dlink_outdate_time	= 70,
    },
    
    gimbal = {--引导头机械伺服机构
        delay                = 0,--启动延迟
        op_time              = 195,--工作时间
        pitch_max            = math.rad(70),--60 俯仰最大角度√
        yaw_max              = math.rad(70),--60 横向最大角度√
        max_tracking_rate    = math.rad(30),--最大跟踪速率
        tracking_gain        = 45,--40 跟踪性能
    },

    autopilot = {--自动姿态伺服机构
        delay                = 0.8,--动作延迟√
        op_time              = 300,--工作时间√
        Tf                   = 0.1,--时间常数
        Knav                 = 4.0,
        Kd                   = 180.0,
        Ka                   = 16.0,
        T1                   = 309.0,
        Tc                   = 0.06,
        Kx                   = 0.1,
        Krx                  = 2.0,
        gload_limit          = 38.0,-- 30.0最大允许过载√√
        fins_limit           = math.rad(30),--24.0 舵面最大偏转角度√
        fins_limit_x         = math.rad(5),
        null_roll            = math.rad(45),--滚转
        accel_coeffs         = { 0, 11.5,-1.2,-0.25, 24.0,
                                 0.0324 * 0.75 * 0.0091 },

        loft_active          = 1,
        loft_factor          = 4.5,
        loft_sin             = math.sin(30/57.3),
        loft_min_range       = 30000,
        loft_off_range       = 18000,
        dV0                  = 393,
    },

    actuator = {
        Tf                   = 0.005,
        D                    = 250.0,
        T1                   = 0.002,
        T2                   = 0.006,
        max_omega            = math.rad(400),--允许最大角速度
        max_delta            = math.rad(22),--20 允许舵面偏转加速度√
        fin_stall            = 1,
        sim_count            = 4,
    },

    proximity_fuze = {--近炸引信
        radius      = 11.0,--10 启动距离
        arm_delay   = 1.6,--延迟（ms）
    },

    -- loft   = 1,
    -- hoj    = 1,
    -- ccm_k0 = 0.08,  -- Counter Countermeasures Probability Factor. Value = 0 - missile has absolutely resistance to countermeasures. Default = 1 (medium probability)
    -- rad_correction = 1,
    -- loft_factor = 4.5,

    ModelData = {
        58 ,  -- model params count
        0.9 ,   -- characteristic square (характеристическая площадь)

        -- параметры зависимости Сx--阻力
        0.015 , -- планка Сx0 на дозвуке ( M << 1) cx_k0
        0.050 , -- высота пика волнового кризиса cx_k1
        0.012 , -- крутизна фронта на подходе к волновому кризису cx_k2
        0.004 , -- планка Cx0 на сверхзвуке ( M >> 1) cx_k3
        1.20  , -- крутизна спада за волновым кризисом cx_k4
        0.90  , -- коэффициент отвала поляры

        -- параметры зависимости Cy
        0.90 , -- планка Сy0 на дозвуке ( M << 1)
        0.75 , -- планка Cy0 на сверхзвуке ( M >> 1)
        1.20 , -- крутизна спада(фронта) за волновым кризисом

        0.5 , -- 7 Alfa_max  максимальный балансировачный угол, радианы
        0.00, --угловая скорость создаваймая моментом газовых рулей

        --    t_statr   t_b      t_accel  t_march   t_inertial   t_break  t_end
        -1.0,   -1.0,       6.0,     4.0,      0.0,          0.0,      1.0e9,           -- time interval
        0.0,    0.0,       9.6,     2.8,      0.0,          0.0,        0.0,           -- fuel flow rate in second kg/sec(секундный расход массы топлива кг/сек)
        0.0,    0.0,   22770.0,  6530.0,      0.0,          0.0,        0.0,           -- thrust

        1.0e9, -- таймер самоликвидации, сек  Self-destructive time, sec
        100.0, -- время работы энергосистемы, сек  Working time of power system, sec
        0, -- абсолютная высота самоликвидации, м  Absolute height of self-destruction, M
        1.0, -- время задержки включения управления (маневр отлета, безопасности), сек  Connection delay time (shunting departure, safety), sec
        30000, -- дальность до цели в момент пуска, при превышении которой ракета выполняется маневр 'горка', м
        18000, -- дальность до цели, при которой маневр 'горка' завершается и ракета переходит на чистую пропорциональную навигацию (должен быть больше или равен предыдущему параметру), м
        0.26,  -- синус угла возвышения траектории набора горки
        50.0, -- продольное ускорения взведения взрывателя  Longitudinal acceleration of fuze arming
        0.0, -- модуль скорости сообщаймый катапультным устройством, вышибным зарядом и тд
        1.19, -- характристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K0
        1.0, -- характристика системы САУ-РАКЕТА,  коэф фильтра второго порядка K1
        2.0, -- характристика системы САУ-РАКЕТА,  полоса пропускания контура управления
         
        -- DLZ data. Use numbers below for your implemetation.
        21.0, -- производная дальности по скорости носителя на высоте 1км, ППС
        -23.0, -- производная дальности по скорости цели на высоте 1км, ЗПС
        -3.0, -- производная по высоте производной дальности по скорости цели, ЗПС
        69000.0, --37000.0 дальность ракурс 180 град (навстречу), Н=5000м, V=900км/ч, м
        28000.0, --14000.0 дальность ракурс 0(в догон) град, Н=5000м, V=900км/ч, м
        105000.0, --80000.0 дальность ракурс 180(навстречу) град, Н=10000м, V=900км/ч, м 69km
        44000.0, --25000.0 дальность ракурс 0(в догон) град, Н=10000м, V=900км/ч, м
        44000.0, --25000.0 дальность ракурс 180 град (навстречу), Н=1000м, V=900км/ч, м
        18500.0, --8500.0 дальность ракурс 0(в догон) град, Н=1000м, V=900км/ч, м 
        4000.0,
        0.4,
        -0.015,
        0.5,
    },
}
declare_weapon(PL_15_AA)
PL_15_AA.sounderName = "Weapons/LaserCannon"
PL_15_AA.shape_table_data.index = PL_15_AA.wsTypeOfWeapon[4]

local pl15cx = 0.00150390623
declare_loadout({
	category = CAT_AIR_TO_AIR, 
	CLSID = "{J10C_PL15}",
	Picture = "PL15.png", 
	attribute = PL_15_AA.wsTypeOfWeapon, 
	displayName = _("PL-15 AAM"),
	Cx_pil = pl15cx,
	Count = 1, 
	Weight = PL15_mass,
	Elements = {
		[1] = {
			DrawArgs = {
				[1] = {1, 1}, 
				[2] = {2, 1}
			}, 
			Position = {0, -0.5, 0}, 
			ShapeName = "PL-15_ByJ10C"
		}
	}
})
declare_loadout({
    category       = CAT_AIR_TO_AIR,
    CLSID          = 'J10C_PL-15_DUAL',
    Picture        = 'pl15.png',
    wsTypeOfWeapon = PL_15_AA.wsTypeOfWeapon,
    attribute      = {4,4,32,WSTYPE_PLACEHOLDER},
    displayName    = _("PL-15 AAM")..' x 2',
    Cx_pil         = pl15cx*2,
    Count          = 2,
    Weight         = 2 * PL15_mass + pylon_dual_mass,
    Elements       = {
        { ShapeName = 'JF-17_PF12_twin', IsAdapter = true, },
        { ShapeName = 'PL-15_ByJ10C',        connector_name = 'dual_PF12L', },
        { ShapeName = 'PL-15_ByJ10C',        connector_name = 'dual_PF12R', },
    }, -- end of Elements
    JettisonSubmunitionOnly = true,
})


