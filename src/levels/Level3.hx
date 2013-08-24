package levels;
import com.haxepunk.HXP;
import defines.GV;
import elements.DarkSky;
import elements.SunGlasses;
import flash.geom.Point;
import gui.InfoText;
import src.units.Player;
import triggers.WreckTrigger;
import units.Princess;
import utils.FollowCam;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Level3 extends GameScene
{
	var player:Player;
	
	public function new() 
	{
		super();
		
		super.begin();
		
		//world size (in tiles)
		var size = new Point(12.5, 500);
		
		// add background + world size
		add(new DarkSky(0, 20, size.x, size.y));
		
		// add player + passing walkable limits (in px)
		player= new Player(6 * GV.k, 0,		// origin pos
							0, 0, 							// min limits
							size.x * GV.k, size.y * GV.k); 	// max limits
		player.setVelocityStep(2, 0);
		player.setVelocityBase(0, 2);
		player.setFrictionAndAccel(0.02, 0.08);
		player.forceSpriteAnim(GV.flyAnim);
		player.muteLaser(true);
		add(player);
		
		// add follow cam and stick it to the player + passing world size (in px)
		var followCam:FollowCam = new FollowCam(player, size.x * GV.k, size.y * GV.k);
		followCam.setScrolling(true, true);
		followCam.lockX(0);
		add(followCam);
		
		// add wreck trigger
		add(new WreckTrigger(0, 0));
		
		//texts 
		add(new InfoText(0, 20, "Level 3\n Beware to the wrecks"));
		add(new InfoText(0, 100, "Catch the princess !", "spawnPrincess"));
		add(new InfoText(0, 200, "Catch the sunglasses !", "spawnSunGlasses"));
		
		
		HXP.screen.color = 0xffffff;
	}
	
	function spawnPrincess():Void 
	{
		// add princess
		add(new Princess(Math.random() * 12.5 * GV.k, HXP.camera.y + HXP.height *2));
	}
	
	function spawnSunGlasses():Void 
	{
		add(new SunGlasses(Math.random() * 12.5 * GV.k, HXP.camera.y+ HXP.height *2));
	}
	
}