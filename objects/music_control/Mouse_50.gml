/// @description Set sound
if(global.options && global.optionState = "Audio") {
		xp = camera_get_view_x(view_camera[0])+x+obj_options.xp;
		yp = camera_get_view_y(view_camera[0])+y+obj_options.yp;
	if(mouse_x > xp && mouse_x < xp + 400 && mouse_y > yp-32 && mouse_y < yp +32) {
		var previousTick = round(global.musVolume*100);
		global.musVolume = (mouse_x-xp)/400;
		if(round(global.musVolume*100) != previousTick && current_time-uiLastTick >= 60) {
			audio_play_sound(snd_ui_slider_tick,1,false,global.sfxVolume);
			uiLastTick = current_time;
		}
		if(variable_global_exists("music")) {
			if(room == room1) {
				audio_sound_gain(global.music,global.musVolume*0.35,0)
			} else {
				audio_sound_gain(global.music,global.musVolume,0)
			}
		}
	}
}
