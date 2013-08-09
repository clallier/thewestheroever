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
	private var followTarget:Entity = null;
	
	override public function new(followTarget:Entity) 
	{
		this.followTarget = followTarget;
		super(followTarget.x, followTarget.y);
		HXP.camera.x = followTarget.x;
		HXP.camera.y = followTarget.y;
	}
	
	public override function update()
	{	
		if (followTarget != null) {
			HXP.camera.x = followTarget.x;
			HXP.camera.y = followTarget.y;
		}
		super.update();
	}
	
}