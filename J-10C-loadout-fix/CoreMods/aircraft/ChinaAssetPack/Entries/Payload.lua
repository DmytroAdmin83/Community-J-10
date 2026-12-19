dofile('Scripts/Database/Weapons/warheads.lua')

tail_solid  = { 1, 1, 1, 1 };
tail_liquid = { 0.9, 0.9, 0.9, 0.05 };

-- utility
dofile(current_mod_path .. '/Entries/Loadouts/tools.lua')
dofile(current_mod_path .. '/Entries/Loadouts/sensors.lua')

-- bomb
dofile(current_mod_path .. '/Entries/Loadouts/bomb_type200.lua')
dofile(current_mod_path .. '/Entries/Loadouts/bomb_misc.lua')
dofile(current_mod_path .. '/Entries/Loadouts/bomb_JG500.lua')
dofile(current_mod_path .. '/Entries/Loadouts/bomb_250WCMD.lua')

-- jsow
dofile(current_mod_path .. '/Entries/Loadouts/jsow_ls6.lua')
dofile(current_mod_path .. '/Entries/Loadouts/jsow_gb6.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_gb6a.lua')

-- rock
dofile(current_mod_path .. '/Entries/Loadouts/rkt_90mm.lua')
dofile(current_mod_path .. '/Entries/Loadouts/rkt_misc.lua')

-- mils
dofile(current_mod_path .. '/Entries/Loadouts/mils_c701.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_c802ak.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_cm802akg.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_ld10.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_pl5.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_sd10.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_pl8.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_pl10E.lua')
-- mils_pl12.lua not loaded: mils_sd10.lua already declares PL-12 (duplicate)
dofile(current_mod_path .. '/Entries/Loadouts/mils_pl15.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_pl20.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_akd.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_yj12.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_yj83kg.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_yj91.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_yj91a.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_kd63.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_kd20.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_hj12.lua')
dofile(current_mod_path .. '/Entries/Loadouts/mils_cm400akg.lua')

-- pod
dofile(current_mod_path .. '/Entries/Loadouts/pod_dlink.lua')
dofile(current_mod_path .. '/Entries/Loadouts/pod_spj.lua')
dofile(current_mod_path .. '/Entries/Loadouts/pod_wmd7.lua')
dofile(current_mod_path .. '/Entries/Loadouts/pod_misc.lua')

-- fuel
dofile(current_mod_path .. '/Entries/Loadouts/fuel_tank.lua')

-- jdam
dofile(current_mod_path .. '/Entries/Loadouts/jdam_ls6.lua')
