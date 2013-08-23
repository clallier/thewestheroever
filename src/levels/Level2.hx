package levels;
import defines.GV;
import flash.geom.Point;
import src.units.Player;
import triggers.BossTrigger;
import utils.FollowCam;
import elements.DarkSky;
import gui.InfoText;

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
		
		// add background + world size
		add(new DarkSky(0, 20, size.x, size.y));
		
		// add player + passing walkable limits (in px)
		player = new Player(6 * GV.k, size.y * GV.k,		// origin pos
							0, 0, 							// min limits
							size.x * GV.k, size.y * GV.k); 	// max limits
		player.setVelocityStep(2, 0);
		player.setVelocityBase(0, -1);
		player.forceSpriteAnim(GV.jetAnim);
		add(player);
		
		// add follow cam and stick it to the player + passing world size (in px)
		followCam = new FollowCam(player, size.x * GV.k, size.y * GV.k);
		followCam.setScrolling(true, false);
		followCam.lockX(0);
		add(followCam);
		
		// boss trigger
		add(new BossTrigger(6 * GV.k, 100 * GV.k));
		
		//texts
		add(new InfoText(0, 210, "Level 2 \n Kill the boss \n to deliver your \n princess"));
		add(new InfoText(0, 70, "HURRY UP!"));
	}
}