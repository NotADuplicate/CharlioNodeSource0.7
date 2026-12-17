/// @description Go fullscreen
xp = camera_get_view_x(view_camera[0])+x+obj_options.xp;
yp = camera_get_view_y(view_camera[0])+y+obj_options.yp;
//instance_create(xp,yp,obj_dashing);
if(global.options && mouse_x > xp-20 && mouse_x < xp + 20 && mouse_y > yp-20 && mouse_y < yp+20 && global.optionState = "General") { //actually be clicked
	obj_options.firstDraw = true;
	var wasChecked = sprite_index == spr_checkedbox;
	event_user(0);
	var isChecked = sprite_index == spr_checkedbox;
	if(wasChecked != isChecked) {
		audio_play_sound(isChecked ? snd_ui_checkbox_on : snd_ui_checkbox_off,1,false,global.sfxVolume);
	}
}
