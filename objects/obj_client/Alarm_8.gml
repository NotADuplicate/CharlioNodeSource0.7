/// @description Initialize Client
show_debug_message(global.serverip)
socket = network_create_socket(network_socket_udp)
var spec = global.spectator;
global.spectator = false;
show_debug_message("Sending get lobbies")
node_send(buffer,"eventName","Get Lobbies","spectator",spec);
activeGame = false;
global.spectator = spec;
global.spectating = spec;
if(spec)
	index = 0;


	show_debug_message("Client tries to connect")
pingSet = current_time;
message = "debug";
	global.connected = false;