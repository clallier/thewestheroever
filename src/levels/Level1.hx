package levels;
import com.haxepunk.HXP;
import com.haxepunk.Scene;
import defines.GV;
import flash.geom.Point;
import src.FollowCam;
import src.Ground;
import src.units.Player;
import triggers.Booster;
import triggers.EnterInJet;
import triggers.ReachJetZone;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Level1 extends GameScene
{
	private var player:Player;
	private var followCam:FollowCam;
	private var booster:Booster;
	
	override public function begin() 
	{
		super.begin();
		
		//world size (in tiles)
		var size = new Point(250, 3);
		
		// add background + world size
		add(new Ground(0, 0, size.x, size.y));
		
		
		// add player + passing walkable limits (in px)
		player = new Player(0, 72, 			// origin pos, y = 4*16 +8 = 72
							0, 56, 			// min limits, yMin = 3*16 +8 = 56 
							size.x * GV.k, 120); // max limits, yMax = 5*16 +8 +32= 120
		player.setVelocityStep(0, GV.k);
		player.setVelocityBase(2, 0);
		add(player);
		
		// add follow cam and stick it to the player + passing world size (in px)
		followCam = new FollowCam(player, size.x * GV.k, size.y * GV.k);
		followCam.lockY(Std.int(-GV.k/2));
		add(followCam);
		
		//triggers
		booster = new Booster(150 * GV.k, 72);
		add(booster);
		add(new ReachJetZone(235 * GV.k, 72, booster));
		add(new EnterInJet(247 * GV.k, 72));
		
		HXP.screen.color = 0x38e1e9; // sky color
	}
	
	override public function update() 
	{
		// loosing condition
		if (player.hp <= 0 ) {
			remove(player);
			HXP.log("You loose, Game over");
		}
			
        super.update();
    }
}