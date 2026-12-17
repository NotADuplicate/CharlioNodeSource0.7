/// @description Start expanding from the top
height = 0;
xp = 50;
xp2 = 1000;
yp = 40;
global.options = false;
global.optionState = "General";
uiSoundOpen = global.options;
uiSoundTab = global.optionState;

scr_load_options();
if(!variable_global_exists("music")) {
	global.music = audio_play_sound(mus_lastStand,1,true,0)
	audio_sound_gain(global.music,0.35*global.musVolume,5000)
}

firstDraw = true;
wipe = false;
borderColor = c_black;
rectColor = c_dkgray;
tabsColor = c_gray;
escapeColor = #202020

global.optionsSurf = surface_create(950,700);

instance_create(275,240,sound_control);
instance_create(275,380,sfx_control);
instance_create(275,520,music_control);

instance_create(275,505,shake_control);

instance_create(175,400,obj_fullscreen);
instance_create(175,500,change_ip);
instance_create_depth(475,400,depth-1,obj_mapToggle);
instance_create(775,400,obj_chatToggle);

instance_create_depth(200,220,depth-1,obj_simpleThrowToggle);
instance_create_depth(450,220,depth-1,obj_statusAlert);
instance_create_depth(700,220,depth-1,obj_instantConfirm);

instance_create(475,625,options_disconnect);

scr_makeBind(475,205,"RMB","rightkey","rightbutton","First Ability");
scr_makeBind(475,261,"Q","Qkey","Qbutton","Second Ability");
scr_makeBind(475,317,"space","spacekey","spacebutton","Third Ability");
scr_makeBind(475,373,"R","Rkey","Rbutton","Fourth Ability");
scr_makeBind(475,429,"M","mapKey","mapbutton","Map");
scr_makeBind(475,485,"P","shopKey","shopbutton","Shop");
scr_makeBind(475,541,"B","backKey","backbutton","Back");

instance_create(475,630,unbind_button);
