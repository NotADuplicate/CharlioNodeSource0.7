/// Send loadout when selecting for comp
if(global.gameMode == "Comp" && loadoutPicking && loadoutPickingIndex == index) { //send loadout
	loadout = []
	for(i = 0; i <8; i++) {
		loadout[i] = (global.loadoutSet[global.selectedLoadout][i].abilityIndex)
	}
	loadout[8] = global.loadoutSet[global.selectedLoadout][8].sprite
	loadout[9] = global.loadoutSet[global.selectedLoadout][9].sprite

	node_send(buffer,"eventName","Loadout Picked","Num",index, "Loadout", loadout)
} else if(rumbleSetup) {
	//pick random passive (TODO)
}