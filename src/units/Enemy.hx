package src.units;

import com.haxepunk.Entity;
import com.haxepunk.HXP;
import com.haxepunk.graphics.Spritemap;
import defines.Vars;
import GameScene;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Enemy extends Entity
{
	private var hp:Int;
	private var timeLived:Float;
	private var sprite:Spritemap;
	
	private function new(x:Float, y:Float) 
	{
		super(x, y);
		
		// base HP
		hp = 1;
		// set type for collision
		type = "enemy"; // TODO 
		// init time lived
		timeLived = 0;
		
		layer = Vars.layerEnemy;
	}
	
	// each enemy type should define this 
	private function move() {};
	private function shoot() {};
	
	
	override public function update() 
	{
		// checkif unit is dead 
		if ( !isDead()) {
			
			// if not move and shoot 
			move();
			shoot();
			checkForVisibility();
			timeLived += HXP.elapsed;
		}
	}
	
	/*
	 * Hit : it lost an HP
	 * */
	public function hit() 
	{
		hp--;	
	}
	
	public function isDead() : Bool
	{
		if (hp <= 0) {
			scene.remove(this);
			
			// emit particles
			GameScene.explosion.explode(centerX, centerY);
			return true;
		}
		
		return false;
	}
	
	public function checkForVisibility() 
	{
		// remove unit only if it's aged of 10 s and is no more visible
 		if (onCamera == false && timeLived > 10) 
			scene.remove(this);
	}
}