package src;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Image;
import com.haxepunk.HXP;
import src.units.Enemy;
import defines.GV;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Laser extends Entity
{

	// Time to live (in s) 
	private var ttl:Float = 1;
	
	public function new(x:Float, y:Float) 
	{
		super(x, y);
		var i:Image = Image.createRect(64, 4, 0xFF0000, 0.7);
		//i.angle = -10;
		graphic = i;
		layer = GV.layerBullets;
		
		setHitbox(64, 4);
		type = GV.laserTag;
	}
	
	public override function moveCollideX(e:Entity)
    {
		// remove itself
        // scene.remove(this); //KILL THEM ALL! 
        
		// if e is an enemy, hurt it
		if (Std.is(e, Enemy)) {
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
		updateTimeToLive();
		moveBy(10, 0, GV.enemyTag);
        super.update();
    }
	
}