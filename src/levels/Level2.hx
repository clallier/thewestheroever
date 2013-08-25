package levels;
import com.haxepunk.HXP;
import com.haxepunk.Sfx;
import defines.GV;
import elements.DarkSky;
import flash.geom.Point;
import gui.InfoText;
import src.units.Enemy;
import src.units.Player;
import src.units.SpaceMonkey;
import triggers.BossTrigger;
import utils.FollowCam;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Level2 extends GameScene
{
	private var player:Player;
	private var followCam:FollowCam;
	private var timeout:Float;
	private var destroyed:Bool;
		
	override public function begin() 
	{
		super.begin();
		destroyed = false;
		
		//world size (in tiles)
		var size = new Point(12.5, 300);
		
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
		add(new BossTrigger(6 * GV.k, 110 * GV.k));
		
		//texts
		add(new InfoText("Level 2\n Fight the Boss\n and deliver the\n princess", 0, 265));
		add(new InfoText("HURRY UP!", 0, 90));
		add(new InfoText("FASTER!", 0, 65, "playAlarm"));
	}
	
	function playAlarm()
	{
		new Sfx("sfx/alarm.mp3").play();
	}
	
	public function gotoLevel3() 
	{
		destroyed = true;
		
		//Text
		add(new InfoText("Woops"));
		
		// destroy camera
		GV.camVibrator.vibrate(2);
		
		// destroy all enemies
		var monkeys: Array<Enemy> = new Array<Enemy>();
		getClass(SpaceMonkey, monkeys);
			
		for (m in monkeys)
			m.hit();
		
		//end of level
		timeout = 2;
		
		// explode player
		player.muteLaser(true);
		GV.explosion.explode(player.x, player.y);
	}
	
	override public function update() 
	{
		super.update();
		
		if (destroyed) {
			timeout -= HXP.elapsed;
			GV.explosion.explode(player.x, player.y);
			
			if (timeout < 0)
				HXP.scene = new Level3();
		}
		
	}
}