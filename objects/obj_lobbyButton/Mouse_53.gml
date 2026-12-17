///Go back to lobby
xp = camera_get_view_x(view_camera[0])+x;
yp = camera_get_view_y(view_camera[0])+y;
highlighted = mouse_x > xp - 180 && mouse_x < xp + 180 && mouse_y < yp + 20 && mouse_y > yp - 20
if(highlighted) {
	
	global.game = 0;
	with(ball_game) {
		node_send(buffer,"eventName","Resend Lobby Players");
	}
	if(instance_exists(inst_game))
		instance_destroy(inst_game)
	with(solo_server) { instance_destroy(); }
	with(obj_tutorial) { instance_destroy(); }
	room_goto(room1);
	global.testMode = false;
}