package elements;

import com.haxepunk.Entity;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Spritemap;
import com.haxepunk.HXP;
import defines.GV;
import gui.HUD;
import src.units.Player;
import utils.Color;
import gui.InfoText;


/**
 * ...
 * @author Godjam - QilinEggs
 */
class SunGlasses extends Entity
{

	private var hero:Entity;
	private var sprite:Spritemap;
	
	public function new(x:Float=0, y:Float=0) 
	{
		super(x, y);
		sprite = new Spritemap("gfx/sunGlasses.png", 9, 4);
		setHitbox(9, 4);
        // animations : fly
        sprite.add(GV.flyAnim, [0]);
        // idle
        //sprite.add(GV.flyAnim, [1, 2], 5);
		sprite.play(GV.flyAnim);
	
		// graphic
		graphic = sprite;
		layer = GV.layerEnemy; // overlapping with the hero
		
		//hero 
		hero = null;
	}
	
	
	override public function update() {
		
		// no hero 
		if(hero == null) { 
			moveBy(0, 2, GV.playerTag);	
		}
		
		// with hero
		else {
			var xOld:Float = x;
			x = hero.x + 2;
			y = hero.y + hero.height - 3; 
			
			// x flip
			if(x-xOld < 0)
				sprite.flipped = false;
			else 
				sprite.flipped = true;
		}
		
		// destroy 
		if (y <= HXP.camera.y - 10) {
			scene.remove(this);
			GV.explosion.explode(x, y); 
			scene.add(new InfoText(0, y / GV.k, "You fail to catch the glasses!"));
		}
		
	}
	
	override public function moveCollideY(e:Entity):Bool {
		// we collide with the player (only once)
		if (e != null && hero == null) {
			
			// Change sky color 
			Color.randomSkyColor();
			
			// up score
			GV.hud.incrementScore(3000); // you got the sunglasses !

			scene.add(new InfoText(0, y / GV.k, "AWESOME!"));

			// follow the hero
			hero = e;
			
			return true;
		}
		return false;
	}
}