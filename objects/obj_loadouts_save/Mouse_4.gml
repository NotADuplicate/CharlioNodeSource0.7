/// @description Save the current loadout
ini_open("Ball.sav");
if(str == "Save") {
	for(i = 0; i < 8; i++) {
		ini_write_string("Save1", "Loadout" + string(global.selectedLoadout) + string(i),global.loadoutSet[global.selectedLoadout][i].abilityName);
	}
	ini_write_string("Save1", "Loadout" + string(global.selectedLoadout) + string(8),global.loadoutSet[global.selectedLoadout][8].name);
	ini_write_string("Save1", "Loadout" + string(global.selectedLoadout) + string(9),global.loadoutSet[global.selectedLoadout][9].name);
} else { //load
	j = 0;
	while(j < 8) {
		loadoutSlot = ini_read_string("Save1", "Loadout" + string(global.selectedLoadout) + string(j),"");
		if(loadoutSlot != "") {
			slot = variable_instance_get(Abilities,loadoutSlot)
			if(slot != undefined) {
				global.loadoutSet[global.selectedLoadout][j] = slot
			}
		}
		j++;
	}
	for (var gunSlot = 8; gunSlot <= 9; gunSlot++) {
		var gunName = ini_read_string("Save1", "Loadout" + string(global.selectedLoadout) + string(gunSlot), "");
		var weapon = scr_name_to_gun(gunName);
		if (weapon != undefined) {
			global.loadoutSet[global.selectedLoadout][gunSlot] = weapon;
		}
	}
}
ini_close();