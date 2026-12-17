/// @description Play feedback for menu transitions from any input path
if(uiSoundOpen != global.options) {
	audio_play_sound(snd_ui_menu_whoosh,1,false,global.sfxVolume);
}
else if(global.options && uiSoundTab != global.optionState) {
	audio_play_sound(snd_ui_tab_switch,1,false,global.sfxVolume);
}
uiSoundOpen = global.options;
uiSoundTab = global.optionState;
