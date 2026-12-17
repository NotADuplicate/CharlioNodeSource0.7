/// @description Get the client to ready up
if(instance_number(obj_playerUI) > 1) {
	obj_client.alarm[2] = 1;
} else {
	instance_create(0,0,no_bots_modal);
}