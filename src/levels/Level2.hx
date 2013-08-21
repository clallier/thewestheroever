package levels;
import com.haxepunk.HXP;
import com.haxepunk.Scene;
import flash.geom.Point;
import src.FollowCam;
import src.units.Player;
import src.units.SpaceMonkey;
import triggers.BossTrigger;
import units.Boss;
import defines.GV;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Level2 extends GameScene
{
	private var player:Player;
	private var followCam:FollowCam;
		
	override public function begin() 
	{
		super.begin();
		
		//world size (in tiles)
		var size = new Point(12.5, 250);
		HXP.screen.color = 0x0;
		HXP.assignedFrameRate = 60;
		
		// add background + world size
		add(new DarkSky(0, 20, size.x, size.y));
		
		// add player + passing walkable limits (in px)
		player = new Player(6 * GV.k, size.y * GV.k,		// origin pos
							0, 0, 							// min limits
							size.x * GV.k, size.y * GV.k); 	// max limits
		player.setVelocityStep(2, 0);
		player.setVelocityBase(0, -1);
		player.inJet = true;
		add(player);
		
		// add follow cam and stick it to the player + passing world size (in px)
		followCam = new FollowCam(player, size.x * GV.k, size.y * GV.k);
		followCam.setScrolling(true, false);
		followCam.lockX(0);
		add(followCam);
		
		// boss trigger
		add(new BossTrigger(6 * GV.k, 100 * GV.k));
	}
}