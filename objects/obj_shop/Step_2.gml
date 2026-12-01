/// @description Play feedback for menu transitions from any input path
if(uiSoundOpen != global.shop) {
	audio_play_sound(snd_ui_menu_whoosh,1,false);
}
else if(global.shop && uiSoundTab != global.shopState) {
	audio_play_sound(snd_ui_tab_switch,1,false);
}
uiSoundOpen = global.shop;
uiSoundTab = global.shopState;
