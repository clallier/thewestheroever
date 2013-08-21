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
class EnterInJet extends Entity
{

		public function new(x:Float, y:Float) 
	{
		super(x, y);
		graphic = Image.createRect(10, 30, 0x00FF00, 1); //TODO use jet img
		setHitbox(10, 30);
		layer = GV.layerPlayer;
	}
	
	override public function update() 
	{
		var e:Entity = collide(GV.playerTag, x, y);
		
		// if player collide
		if (e != null && Std.is(e, Player)) {
			
			HXP.scene.remove(e);
			HXP.scene = new Level2();
		}
	}
}