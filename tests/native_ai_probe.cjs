// Generate an isolated GameMaker probe in TEMP; never modify the game project.
// Copies the real sprites, planner, collision handler and ball physics.
// node tests/native_ai_probe.cjs [top-left|top-right|bottom-left|bottom-right|travel-tower|travel-tower-before]
const fs = require('node:fs'), path = require('node:path'), os = require('node:os'), crypto = require('node:crypto');
const repo = path.resolve(__dirname, '..');
const root = path.join(os.tmpdir(), 'charlio-native-ai-probe');
const scenario = process.argv[2] || 'top-left';
const travelTower = scenario.startsWith('travel-tower');
const corner = travelTower ? 'top-left' : scenario;
if (!['top-left', 'top-right', 'bottom-left', 'bottom-right'].includes(corner)) throw new Error('Unknown corner');
const sx = corner.endsWith('right') ? -1 : 1;
const sy = corner.startsWith('bottom') ? -1 : 1;
const read = p => JSON.parse(fs.readFileSync(path.join(repo, p), 'utf8').replace(/,\s*([}\]])/g, '$1'));
const write = (p, value) => {
  const target = path.join(root, p); fs.mkdirSync(path.dirname(target), {recursive: true});
  fs.writeFileSync(target, typeof value === 'string' ? value : JSON.stringify(value, null, 2));
};
fs.mkdirSync(root, {recursive: true});
fs.cpSync(path.join(repo, 'options'), path.join(root, 'options'), {recursive: true});
const project = read('CharlioNodeSource0.7.yyp');
project.name = project['%Name'] = 'NativeAIProbe';
project.resources = []; project.IncludedFiles = []; project.LibraryEmitters = [];
project.RoomOrderNodes = [{roomId: {name: 'probe_room', path: 'rooms/probe_room/probe_room.yy'}}];
delete project.prefabPackages;
function resource(name, kind) {
  const p = kind + '/' + name + '/' + name + '.yy';
  project.resources.push({id: {name, path: p}}); return {name, path: p};
}
for (const sprite of ['spr_blueWalkForward', 'spr_charging', 'spr_dark']) {
  fs.cpSync(path.join(repo, 'sprites', sprite), path.join(root, 'sprites', sprite), {recursive: true});
  resource(sprite, 'sprites');
}
const main = read('options/main/options_main.yy');
main.option_gameguid = '{' + crypto.randomUUID() + '}'; main.option_game_speed = 30;
write('options/main/options_main.yy', main);
const windows = read('options/windows/options_windows.yy');
windows.option_windows_disable_sandbox = true; windows.option_windows_start_fullscreen = false;
windows.option_windows_steam_use_alternative_launcher = false;
write('options/windows/options_windows.yy', windows);
function object(name, sprite, events = {}, parent = null) {
  const obj = read('objects/obj_AI/obj_AI.yy');
  obj.name = obj['%Name'] = name; obj.parentObjectId = parent;
  obj.spriteId = sprite ? {name: sprite, path: 'sprites/' + sprite + '/' + sprite + '.yy'} : null;
  obj.spriteMaskId = null; obj.eventList = []; obj.visible = false;
  for (const [file, code] of Object.entries(events)) {
    const [kind, number] = file.split('_');
    const eventType = {Create: 0, Step: 3, Collision: 4}[kind];
    obj.eventList.push({'$GMEvent': 'v1', '%Name': '', eventNum: Number(number) || 0, eventType,
      collisionObjectId: kind === 'Collision' ? {name: 'obj_bigBall', path: 'objects/obj_bigBall/obj_bigBall.yy'} : null,
      isDnD: false, name: '', resourceType: 'GMEvent', resourceVersion: '2.0'});
    write('objects/' + name + '/' + file + '.gml', code);
  }
  write('objects/' + name + '/' + name + '.yy', obj); resource(name, 'objects');
}
object('ball_wall', 'spr_dark');
object('server_walls', 'spr_dark', {}, {name: 'ball_wall', path: 'objects/ball_wall/ball_wall.yy'});
object('ball_diagonal_wall', 'spr_dark'); object('obj_turret', 'spr_dark');
object('probe_enemy', null);
object('obj_bigBall', 'spr_charging', {
  Create_0: 'radius=32; fric=0.4; oil=0; murderball=0; xspd=0; yspd=0; image_xscale=2; image_yscale=2;',
  Step_2: 'scr_ballStep(1);'
});
const actorEvents = {
  Create_0: `state="${travelTower ? 'Travel Ball' : 'Push'}"; team=2; num=1; link=id; dashing=0;
image_xscale=-1.5; image_yscale=1.5; image_speed=0;
bleed=0; frost=0; enraged=false; pushingBall=0; pushing=0.5; reload=0; ammo=0;
ballApproachPath=-1; navigationPath=-1; walkingAround=false; ballStageGoal=noone; ballRecoveryGoal=noone;
ballDislodgeTime=0; ballDislodging=false;ballDislodgeTargetX=x;ballDislodgeTargetY=y;
ballDislodgeX=obj_bigBall.x; ballDislodgeY=obj_bigBall.y;
ballProgressX=obj_bigBall.x; ballProgressY=obj_bigBall.y; ballBodyContact=false; ballBodyPushTime=0; ballPushStallTime=0;
ballApproachProgressX=x; ballApproachProgressY=y; ballApproachNoProgressTime=0;
enemy=noone;enemyDistances=array_create(7,1000);pointDir=0;gunDir=0;knownLocation=0;recentlySwithced=0;
hp=250;levels=3;escapeTower=noone;towerBallRange=[];skirmishTowerWaitTime=0;skirmishTowerEnemy=noone;
gunObj={name:"Pistol", maxRange:180, aiUse:function(_ai,_dir){}};
targetX=x;targetY=y;pushPos={x:obj_bigBall.x-(${sx})*20,y:obj_bigBall.y};frame=0;`,
  Step_0: `scr_ball_push_tick();
if(pushingBall>0) {pushingBall--;if(pushingBall==0) path_speed*=2;}
if(${travelTower ? 'true' : 'false'} && state=="Travel Ball" && frame mod 10==0) {
 targetX=obj_bigBall.x;targetY=obj_bigBall.y;scr_ai_safe_tower_target();
 scr_pathfind(targetX,targetY,5,true);
}
if(frame mod 3==0 && state=="Push") {
 pushPos={x:obj_bigBall.x-(${sx})*20,y:obj_bigBall.y}; scr_ball_approach();
 file_text_write_string(global.report, json_stringify({frame:frame,x:x,y:y,speed:speed,
   path:path_index,path_speed:path_speed,pos:path_position,walk:walkingAround,
   targetX:targetX,targetY:targetY,dislodge:ballDislodgeTime,contacts:global.contacts,
   ballX:obj_bigBall.x,ballY:obj_bigBall.y,stage:is_struct(ballStageGoal),state:state}));file_text_writeln(global.report);
}
frame++;
if(speed>0.5) path_end();
if(frame>=120) {
 var _moved=point_distance(512,512,obj_bigBall.x,obj_bigBall.y);
 file_text_write_string(global.report,json_stringify({result:"summary",corner:"${scenario}",
   moved:_moved,contacts:global.contacts,
   pass:${travelTower ? scenario.endsWith('-before') ? '!global.enteredPush && global.contacts==0' : 'global.enteredPush && global.contacts>0' : '_moved>64 && global.contacts>0'},
   enteredPush:global.enteredPush,state:state,aiX:x,aiY:y,
   ballX:obj_bigBall.x,ballY:obj_bigBall.y}));
 file_text_writeln(global.report);file_text_close(global.report);game_end();
}
`,
  Collision_obj_bigBall: fs.readFileSync(path.join(repo, 'objects/obj_AI/Collision_obj_bigBall.gml'), 'utf8')
};
if (travelTower) {
  let step = fs.readFileSync(path.join(repo, 'objects/obj_AI/Step_1.gml'), 'utf8');
  // Reproduce the old 150px acquisition rule without relying on a moving HEAD.
  if (scenario.endsWith('-before')) step = step.replace('else if(scr_ai_ready_to_push_ball())',
    'else if(point_distance(x,y,obj_bigBall.x,obj_bigBall.y)<150 && collision_line(x,y,obj_bigBall.x,obj_bigBall.y,ball_wall,false,false)==noone)');
  actorEvents.Step_1 = step + '\nif(state=="Push") global.enteredPush=true;';
}
object('obj_AI', 'spr_blueWalkForward', actorEvents);
const report = path.join(root, 'report.jsonl').replaceAll('\\', '/');
object('probe_controller', null, {Create_0: `
window_set_size(64,64);window_set_position(-30000,-30000);
global.report=file_text_open_write(${JSON.stringify(report)});
global.contacts=0;
global.testMode=false;
global.enteredPush=false;global.aiPushing=array_create(8,false);
exception_unhandled_handler(function(_e) {file_text_write_string(global.report,"ERROR "+_e.message);file_text_close(global.report);game_end();});
global.teamNum=array_create(10,0);global.teamNum[2]=1;
global.bb=mp_grid_create(0,0,32,32,32,32);global.AiPathGrid=global.bb;
${travelTower ? '/*' : ''}var _top=instance_create_depth(512,0,0,server_walls);
_top.image_xscale=64;_top.image_yscale=20;
_top.x+=512-(_top.bbox_left+_top.bbox_right)/2;
_top.y+=${sy > 0 ? '479-_top.bbox_bottom' : '545-_top.bbox_top'};
var _left=instance_create_depth(0,512,0,server_walls);
_left.image_xscale=20;_left.image_yscale=64;
_left.x+=${sx > 0 ? '479-_left.bbox_right' : '545-_left.bbox_left'};
_left.y+=512-(_left.bbox_top+_left.bbox_bottom)/2;
${travelTower ? '*/' : ''}
mp_grid_add_instances(global.bb,ball_wall,false);
instance_create_depth(${travelTower ? 480 : 512},512,0,obj_bigBall);
var _ai=instance_create_depth(${travelTower ? 128 : 512 + sx * 88},${travelTower ? 512 : 512 + sy * 88},0,obj_AI);
${travelTower ? `var _tower=instance_create_depth(512,512,0,obj_turret);
_tower.hp=9999;_tower.num=2;_tower.bigRange=260;_tower.target=obj_bigBall;_tower.broken=false;
_ai.enemy=instance_create_depth(1000,1000,0,probe_enemy);_ai.enemy.hp=250;_ai.enemy.frost=0;` : ''}
`});
for (const name of ['scr_ball_approach', 'scr_pushBallPath', 'scr_pathfind', 'scr_ballStep']) {
  const meta = read('scripts/' + name + '/' + name + '.yy');
  write('scripts/' + name + '/' + name + '.yy', meta);
  write('scripts/' + name + '/' + name + '.gml', fs.readFileSync(path.join(repo, 'scripts', name, name + '.gml'), 'utf8'));
  resource(name, 'scripts');
}
const support = read('scripts/scr_ballStep/scr_ballStep.yy');
support.name = support['%Name'] = 'probe_support';
write('scripts/probe_support/probe_support.yy', support); resource('probe_support', 'scripts');
write('scripts/probe_support/probe_support.gml', `function scr_ball_move(_dir,_spd,_num) {
global.contacts++;obj_bigBall.xspd+=lengthdir_x(_spd,_dir);obj_bigBall.yspd+=lengthdir_y(_spd,_dir);
} function scr_dummy_damage(_a,_b,_c,_d,_e) {}`);
const room = read('rooms/room0/room0.yy');
const templateLayer = room.layers.find(l => l.resourceType === 'GMRInstanceLayer');
const instance = {...templateLayer.instances[0], name: 'inst_probe', '%Name': 'inst_probe',
  objectId: {name: 'probe_controller', path: 'objects/probe_controller/probe_controller.yy'},
  hasCreationCode: false, properties: [], x: 0, y: 0, scaleX: 1, scaleY: 1};
room.name = room['%Name'] = 'probe_room'; room.creationCodeFile = ''; room.parentRoom = null;
room.roomSettings.Width = 1024;room.roomSettings.Height = 1024;room.viewSettings.enableViews = false;
room.instanceCreationOrder = [{name: 'inst_probe', path: 'rooms/probe_room/probe_room.yy'}];
room.layers = [{...templateLayer, name: 'Instances', '%Name': 'Instances', instances: [instance], layers: []}];
write('rooms/probe_room/probe_room.yy', room); resource('probe_room', 'rooms');
write('NativeAIProbe.yyp', project);
console.log(root);
