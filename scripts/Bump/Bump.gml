// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Bump() constructor {
	sprite = spr_blast;
	ammoCost = 1;
	cooldown = 8; 
	name = "Bump"
	abilityName = "bump"
	text = "Apply knockback to nearby players and the ball towards your mouse."
	tooltip = ["Bump allies at enemies to put them on the offensive"]
	
	stats = new AbilityStats();
	stats.ballPush = 5;
	
	static abilityPressed = function(buffer) {
		if(global.ammo >= ammoCost) {
			scr_ability_shoot(obj_bump);
	        scr_ball_ammo(ammoCost);
			return(cooldown);
		}
		else { return(0); }
	}
	
	static aiUse = function(ai, dir) {
		ai.ammo -= ammoCost;
		dir += random_range(-1,1) * ai.inaccuracy;
		node_send(ball_game.buffer,"eventName","Bullet","Num",ai.num,"X", ai.x, "Y", ai.y, "Obj", obj_bump, "Dir", dir)
	}
	
	static aiConsider = function(ai) {
		switch(ai.state) {
			case "Flee":
				if(ai.enemyDistances[ai.mistakes*2]<30 && random_range(0,1) > 0.5) {
					aiUse(ai, point_direction(ai.x,ai.y,ai.enemy.x,ai.enemy.y))
				}
			break;
			case "Push":
				with(ai) {
					if(point_distance(x,y, obj_bigBall.x,obj_bigBall.y) < 60 && ((random(1) > 0.95) || point_distance(x,y,tower.x,tower.y) < 150)) {
						dir = point_direction(pushPos.x,pushPos.y,obj_bigBall.x,obj_bigBall.y)
						other.aiUse(self,dir);
					}
				}
			break;
		}
	}
	
	static aiDecisions = function(ai) {
		if(ai.enemyDistances[0]-30 < ai.fightingDist - ai.enemyDistances[0]) { ai.fightingDist = 30; }
		return;
	}
}