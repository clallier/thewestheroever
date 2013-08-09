package src;

import com.haxepunk.Entity;
import com.haxepunk.HXP;
import com.haxepunk.graphics.Image;
/**
 * ...
 * @author Godjam - QilinEggs
 */
class Laser extends Entity
{

	// Time to live (in s) 
	private var ttl:Float = 0.1;
	
	public function new(x:Float, y:Float) 
	{
		super(x, y);
		var i:Image = Image.createRect(200, 4);
		//i.angle = -10;
		graphic = i;
		
		setHitbox(200, 4);
		type = "laser";
	}
	
	public override function moveCollideX(e:Entity)
    {
        scene.remove(e);
        scene.remove(this);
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
		moveBy(0, 0, "enemy");
        super.update();
    }
	
}