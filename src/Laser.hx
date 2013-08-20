package src;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Image;
import com.haxepunk.HXP;
import src.units.Enemy;
import defines.GV;
import GameScene;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Laser extends Entity
{

	// Time to live (in s) 
	private var ttl:Float = 1;
	private var isVertical:Bool;
	
	public function new(x:Float, y:Float, isVertical:Bool = false) 
	{
		super(x, y);
		this.isVertical = isVertical;
		
		var w:Int = 64;
		var h:Int = 4;
		
		if (isVertical) {
			w = 4;
			h = 64;
		}
			
		var i:Image = Image.createRect(w, h, 0xFF0000, 0.7);
		graphic = i;
		layer = GV.layerBullets;
		
		setHitbox(w, h);
		type = GV.laserTag;
	}
	
	private function collideTest()
    {
		// remove itself
        // scene.remove(this); //KILL THEM ALL! 
		
		var e:Entity = collide(GV.enemyTag, x, y);
        
		// if e is an enemy, hurt it
		if (e != null && Std.is(e, Enemy)) {
			Reflect.callMethod(e, Reflect.field(e,"hit"), []);
		}
		
		return true;
    }
	
	public function updateTimeToLive() : Void
    {
        ttl -= HXP.elapsed;
		
		if(ttl < 0)
			scene.remove(this);
    }
 
    public override function update()
    {
		var mx:Int = 10;
		var my:Int = 0;
		
		if (isVertical) {
			mx = 0;
			my = -10;
		}
		
		updateTimeToLive();
		
		moveBy(mx, my);
        collideTest();
		super.update();
    }
	
}