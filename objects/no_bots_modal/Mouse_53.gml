if(point_distance(mouse_x,mouse_y,650,480) < 40) {
	instance_destroy();
} else if(point_distance(mouse_x,mouse_y,350,480) < 40) {
	obj_client.alarm[2] = 1;
	instance_destroy();
}
if(instance_exists(ball_player)) {
	instance_destroy();
}