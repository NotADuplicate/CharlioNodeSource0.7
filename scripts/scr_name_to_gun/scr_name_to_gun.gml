function scr_name_to_gun(_name) {
	var _guns = Abilities.gun;
	for (var i = 0; i < array_length(_guns); i++) {
		if (_guns[i].name == _name) {
			return _guns[i];
		}
	}
	return undefined;
}
