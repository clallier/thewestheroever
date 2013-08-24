package units;

import com.haxepunk.graphics.Spritemap;
import com.haxepunk.HXP;
import src.units.Enemy;
import defines.GV;
import src.units.SpaceMonkey;
import utils.Color;
import com.haxepunk.Sfx;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Boss extends Enemy
{
	private var dX:Float;
	private var dY:Float;
	private var timeout:Float;
	private var invincible:Bool;
	private var xSpeed:Float;
	private var baseTimeout:Float; 
	
	public function new(x:Float, y:Float) 
	{
		super(x, y);
		
		// init cost
		cost = 10000;
		// life
		hp = 100;
		GV.hud.updateBossLife(hp);
		
		sprite = new Spritemap("gfx/DK.png", 32, 32);
		/*
		sprite.add("walk", [1, 2], 5);
		sprite.play("walk");
		*/
		
		// graphic setup
		setHitbox(32, 24, 4);
		graphic = sprite;
		layer = GV.layerBoss;
		
		// mvt
		dX = Math.random() * (10.5 * GV.k);
		dY = -height;
		
		// timeout
		timeout = 5;
		invincible = true;
		baseTimeout = 1;
		
		//x pos lerp speed
		xSpeed = 0.05;
	}
	
	override public function hit() {
		if (invincible)
			return;
		
		super.hit();
		GV.hud.updateBossLife(hp);
	}
	
	override private function move() 
	{
		// take new target position 
		if (Math.abs(dX-x) < 2) {
			dX = Math.random() * (10.5 * GV.k);
			if (dX > x)
				sprite.flipped = true;
			else
				sprite.flipped = false;
		}
		
		if (dY != 5)
			dY = HXP.lerp(dY, 5, 0.01);
			
		
		x = HXP.lerp(x, dX, xSpeed);
		y = HXP.camera.y + dY;
		//HXP.log(dX + " " + x);
	}	
	
	override private function shoot() 
	{
		if (timeout < 0 && Math.abs(dX-x) < 2) {
			
			// Pop 3 new space monkeys
			for (i in 0...3)  
				scene.add(new SpaceMonkey(x, y+halfHeight));
			
			timeout = baseTimeout;
			
			// stop invicibility
			if(invincible)
				invincible = false;
		}
		
		timeout -= HXP.elapsed;
	}
	
	public function boost() {
		xSpeed = 0.1; // X2 !
		baseTimeout = 0.5;
	}
	
	override public function isDead() : Bool
	{
		if (hp <= 0) {
			scene.remove(this);
			
			// emit particles
			GV.explosion.explode(centerX, centerY);
			// update score
			GV.hud.incrementScore(Std.int(cost));
			// destroy camera
			GV.camVibrator.vibrate(0.2);
			// destroy sky
			Color.fadeSkyColor(0xffffffff);
			// sfx
			new Sfx("sfx/big_explosion.mp3").play();
		
			// destroy all enemies
			var monkeys: Array<Enemy> = new Array<Enemy>();
			scene.getClass(SpaceMonkey, monkeys);
			
			for (m in monkeys)
				m.hit();
		
			//end of level
		
			return true;
		}
		
		return false;
	}	
}