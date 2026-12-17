/// @description Set sound
if(global.options && global.optionState = "Audio") {
		xp = camera_get_view_x(view_camera[0])+x+obj_options.xp;
		yp = camera_get_view_y(view_camera[0])+y+obj_options.yp;
	if(mouse_x > xp && mouse_x < xp + 400 && mouse_y > yp-32 && mouse_y < yp +32) {
		var previousTick = round(global.sfxVolume*100);
		global.sfxVolume = (mouse_x-xp)/400;
		if(round(global.sfxVolume*100) != previousTick && current_time-uiLastTick >= 60) {
			audio_play_sound(snd_ui_slider_tick,1,false,global.sfxVolume);
			uiLastTick = current_time;
		}
	}
}
