/// @description Set all abilities
alarm[0] = 1;
alarm[1] = 3; // load unlocks

window_set_fullscreen(true)

cleaver = new Cleaver();
block = new Block();
molotov = new Molotov();
healBomb = new HealBomb();
dash = new Dash();
flash = new Flash();
shuriken = new Shuriken();
hook = new Hook();
heal = new Heal();
bloodshot = new Bloodshot();
bump = new Bump();
rocket = new Rocket();
flareGun = new FlareGun();
ghost = new Ghost();
reflect = new Reflect();
armorBreak = new ArmorBreak(); 
sleepDart = new SleepDart();
ninjaSlash = new NinjaDash();
blastOff = new BlastOff();
bat = new Bat();
teleport = new Teleport();
curse = new Curse();
poisonDagger = new PoisonDagger();
shatter = new Shatter();
wall = new Wall();
implosion = new Implosion();
chomp = new Chomp();
finisher = new Finisher()
holster = new Holster()
frost = new Frost();
axe = new Axe();
duelBomb = new DuelBomb()
swapper = new Swapper();
push = new Push();
chainbreaker = new Chainbreaker();
upgrade = new Upgrade();
deathtouch = new Deathtouch();
junglePotion = new JunglePotion();
revive = new Revive();
glassShield = new GlassShield();
rest = new Rest();
bodyslam = new BodySlam();
telekenesis = new Telekenesis();
kick = new Kick();
enrage = new Enrage();
milk = new Milk();
decay = new Decay();
glove = new Catch();
plasmaBomb = new PlasmaBomb();
sponge = new Protect();
malpractice = new Malpractice();
oil = new Oil();
whirlwind = new Whirlwind();
airstrike = new Airstrike();
quickTap = new QuickTap();

//Primary weapons
pistol = new Pistol();
melee = new Melee();
shotgun = new Shotgun();
grenade = new GrenadeLauncher();
chargeGun = new ChargeGun();
popGun = new PopGun();
minigun = new Minigun();
rifle = new Rifle();
boomerang = new Boomerang();
voidGun = new VoidGun();
curveGun = new CurveGun();

// Alternate projectiles used outside the standard gun list.
chargedPistol = new ChargeGun(chad_bullet);
bfg = {sprite: spr_BFG, held_sprite: spr_BFG, name: "BFG", bullet: obj_BFG, unlocked: false, description: ""};
piratePistol = {sprite: spr_pistol, held_sprite: spr_pistol, name: "Pistol", bullet: pirate_bullet, unlocked: false, description: pistol.description};

global.attack = pistol;
global.holster = pistol;

gunObjs = [pistol, melee, shotgun, grenade, chargeGun, popGun, minigun];

global.unlocks = 0;

global.loadoutSet[0] = [shuriken, flash, bloodshot, frost, armorBreak, cleaver, healBomb, blastOff, popGun, chargeGun];
global.loadoutSet[1] = [axe, dash, flareGun, molotov, block, rocket, implosion, heal, grenade, melee];
global.loadoutSet[2] = [heal, junglePotion, finisher, glassShield, revive, milk, healBomb, deathtouch, shotgun, pistol];
global.selectedLoadout = 1;
simpleAbilities = [flash, shatter, finisher, frost, deathtouch, cleaver, bump, blastOff, axe, dash, flareGun, molotov, block, heal, healBomb, implosion];
//simpleAbilities = [wall, oil, kick, enrage, glassShield, implosion, push, chomp, shatter, poisonDagger, revive, hook, curse, plasmaBomb, revive, ninjaSlash];