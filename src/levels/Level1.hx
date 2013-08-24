package levels;
import com.haxepunk.HXP;
import defines.GV;
import elements.Ground;
import flash.geom.Point;
import src.units.Player;
import triggers.MonkeysTrigger;
import triggers.EnterInJet;
import utils.FollowCam;
import gui.InfoText;
import com.haxepunk.Sfx;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Level1 extends GameScene
{
	private var player:Player;
	private var followCam:FollowCam;
	private var trigger:MonkeysTrigger;
	private var music:Sfx;
	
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
		trigger = new MonkeysTrigger(150 * GV.k, 72);
		add(trigger);
		add(new EnterInJet(247 * GV.k, 72));
		
		HXP.screen.color = 0x38e1e9; // sky color
		
		//texts
		add(new InfoText(10, 0, "Arrow to move"));
		add(new InfoText(40, 0, "Spacebar to shoot"));
		add(new InfoText(70, 0, "Level 1\n GO EAST!", "launchMusic"));
		add(new InfoText(130, 0, "Grab the burger"));
		add(new InfoText(220, 0, "Enter the jet", "deactiveMonkeysTrigger"));
		
		// music  
		music = new Sfx("sfx/Beam Me Up.mp3");
		if (music.playing)
			music.stop();
	}
	
	function launchMusic():Void
	{
		music.play();
	}
	
	function deactiveMonkeysTrigger():Void 
	{
		trigger.active = false;
		player.muteLaser(true);
	}
	
	
}