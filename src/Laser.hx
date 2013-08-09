package src;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Image;
/**
 * ...
 * @author Godjam - QilinEggs
 */
class Laser extends Entity
{

	public function new(x:Float, y:Float) 
	{
		super(x, y);
		graphic = Image.createRect(64, 4);		
		setHitbox(64, 4);
		type = "laser";
	}
	
	public override function moveCollideX(e:Entity)
    {
        scene.remove(e);
        scene.remove(this);
        return true;
    }
 
    public override function update()
    {
        moveBy(20, 0, "enemy");
        super.update();
    }
	
}