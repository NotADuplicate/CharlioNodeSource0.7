/// @description Insert description here
// You can write your code in this editor
if(!instance_exists(obj_lobby)) {
	draw_self();
	draw_text_colour(x,y-10,"Disconnect",c_red,c_red,c_red,c_red,1)
	if(room == room1) {
		if(global.connected)
			draw_text(512,y-200,"")
		else if(!global.testMode)
			draw_text_colour(x,y-10,"Connection Failed",c_red,c_red,c_red,c_red,1)
	}
}