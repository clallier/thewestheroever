package triggers;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Image;
import com.haxepunk.HXP;
import defines.GV;
import levels.Level2;
import src.units.Player;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class ReachJetZone extends Entity
{
	private var monkeyEmiter:Entity;
	
	public function new(x:Float, y:Float, monkeyEmiter:Entity) 
	{
		super(x, y);
		//graphic = Image.createRect(10, 30, 0x00FF00, 1);
		//layer = GV.layerPlayer;
		setHitbox(10, 30);
		this.monkeyEmiter = monkeyEmiter;
	}
	
	override public function update() 
	{
		var e:Entity = collide(GV.playerTag, x, y);
		
		// if player collide
		if (e != null && Std.is(e, Player)) {
			
			// stop spawn
			if (monkeyEmiter != null)
				monkeyEmiter.active = false;
		}
	}
}