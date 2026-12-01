// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_get_or_create_gun(_playerNum) {
	var _gun = noone;
	with(obj_gun) {
		if(num == _playerNum) {
			_gun = id;
		}
	}
	if(_gun == noone) {
		_gun = instance_create(0,0,obj_gun);
		_gun.num = _playerNum;
	}
	return _gun;
}

function scr_gunVisual(gunName,gunObj){
	var _weapon = scr_name_to_gun(gunName);
	if (_weapon == undefined) {
		return;
	}
	gunObj.sprite_index = _weapon.held_sprite;
	switch(_weapon.bullet) {
		case other_bolt:
		case obj_curve:
		case obj_grenade:
			gunObj.baseScale = 1.5;
		break;
		case obj_boomerang:
		case obj_bullet:
			gunObj.baseScale = 0.8;
		break;
		case virgin_bullet:
		case obj_minigun:
		case obj_shotgun:
			gunObj.baseScale = 2;
		break;
		case obj_ARbullet:
			gunObj.baseScale = 1.25;
		break;
		case obj_melee:
		case obj_void:
			gunObj.baseScale = 1;
		break;
	}
}
