package src;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Text;
import com.haxepunk.HXP;
import com.haxepunk.math.Vector;
import flash.geom.Point;


/**
 * ...
 * @author Godjam - QilinEggs
 */
class FollowCam extends Entity
{
	// the entity to follow
	private var followTarget:Entity = null;
	
	// permit to choose the scroll axis
	private var isStickedOnY:Bool = false; //TODO accessors
	
	override public function new(followTarget:Entity) 
	{
		this.followTarget = followTarget;
		super(followTarget.x, followTarget.y);
	}
	
	public override function update()
	{	
		if (followTarget != null) {
			// if camera should stick target on Y 
			if(isStickedOnY == true)
				HXP.camera.y = followTarget.y;
			
			// else if camera should stick on X
			else
				HXP.camera.x = followTarget.x;
		}
		super.update();
	}
	
}