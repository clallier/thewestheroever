package src;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Text;
import com.haxepunk.HXP;
import com.haxepunk.math.Vector;
import flash.geom.Point;
import defines.GV;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class FollowCam extends Entity
{
	// the entity to follow
	private var followTarget:Entity = null;
	
	// permit to choose the scroll axis
	private var isStickedOnY:Bool;
	private var isIncreasing:Bool;
	private	var mapWidth:Float;
	private	var mapHeight:Float;
	override public function new(followTarget:Entity, xMax:Float, yMax:Float) 
	{
		this.followTarget = followTarget;
		super(followTarget.x, followTarget.y);
		setScrolling(false, true);
		mapWidth = xMax;
		mapHeight = yMax;
	}
	
	/**
	 * Permit to configure camera scrolling
	 * @param	stickedOnY : follow the Y axis or the X one ?
	 * @param	increasing : or decreasing ?
	 */
	public function setScrolling(stickedOnY:Bool, increasing:Bool) {
		isStickedOnY = stickedOnY;
		isIncreasing = increasing;
	}
	
	public override function update()
	{	
		if (followTarget != null) {
			// if camera should stick target on Y 
			if(isStickedOnY == true )
				followOnY();
			
			// else if camera should stick on X
			else
				followOnX();
		}
		super.update();
	}
	
	// Check horizontal axis
	private function followOnX() 
	{
		var offSetMax:Float = HXP.width * (1-GV.camOffset);
		var offSetMin:Float = HXP.width * GV.camOffset;
		var offSet:Float;
		
		if (isIncreasing)
			offSet = offSetMin;
		else
			offSet = offSetMax - followTarget.width;
		
		// move left
		if (followTarget.x - HXP.camera.x < offSet && HXP.camera.x > 0) {
			HXP.camera.x -= GV.camSpeed;
		}
		
		//move right
		else if (followTarget.x - HXP.camera.x >  offSet && 
		HXP.camera.x + HXP.width < mapWidth) 
		{
			HXP.camera.x += GV.camSpeed;
		}
	}
	
	private function followOnY() 
	{	
		// move down 
		if (followTarget.y - HXP.camera.y < GV.camOffset && HXP.camera.y > 0) {
			HXP.camera.y -= GV.camSpeed;
		}
		
		//move up
		else if ((HXP.camera.y + HXP.height) - (followTarget.y + followTarget.height) < GV.camOffset && 
		HXP.camera.y + HXP.height < mapHeight) 
		{
			HXP.camera.y += GV.camSpeed;
		}
	}
}