/// @description Go fullscreen
xp = camera_get_view_x(view_camera[0])+x+obj_options.xp;
yp = camera_get_view_y(view_camera[0])+y+obj_options.yp;
//instance_create(xp,yp,obj_dashing);
if(global.options && mouse_x > xp-20 && mouse_x < xp + 20 && mouse_y > yp-20 && mouse_y < yp+20 && global.optionState = "General") { //actually be clicked
	with(obj_fullscreen) {
		if window_get_fullscreen(){
			window_set_fullscreen(false);
			sprite_index = spr_checkbox;
		}
	}
	global.serverip = get_string("IP","");
}
