package levels;
import flash.geom.Point;
import gui.Button;
import haxe.ds.Vector.Vector;
import src.FollowCam;
import src.Ground;
import com.haxepunk.HXP;
import src.units.GroundMonkey;
import src.units.Player;
import utils.Color;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Level1 extends GameScene
{
	private var player:Player;
	private var followCam:FollowCam;
	private var size:Point;
	private var spawnTimer:Float;
	private var ground:Ground;
	
	override public function begin() 
	{
		super.begin();
		
		//world size
		size = new Point(250, 3);
		
		// add background + world size
		ground = new Ground(0, 0, size.x, size.y);
		add(ground);
		
		// add player + passing walkable limits (in px)
		player = new Player(0, 72, 			// origin pos, y = 4*16 +8 = 72
							0, 56, 			// min limits, yMin = 3*16 +8 = 56 
							size.x * 16, 120); // max limits, yMax = 5*16 +8 +32= 120
		player.setVelocityStep(0, 16);
		player.setVelocityBase(2, 0);
		add(player);
		
		// add follow cam and stick it to the player + passing world size (in px)
		followCam = new FollowCam(player, size.x*16, size.y*16);
		add(followCam);
		
		// 10 sec before the begin of spawning enemies
		spawnTimer = 0;

		
		// magic offset // TODO ! 
		HXP.camera.y -= 8;
		HXP.screen.color = 0x38e1e9; // sky color
		
		var btn:Button = new Button( "Start", 10, 10, 30, 10, changeSkyColor);
		add(btn);
	}
	
	override public function update() 
	{
        spawnTimer -= HXP.elapsed;
        if (spawnTimer < 0)
            spawn();
			
        super.update();
		//HXP.log(HXP.camera);
    }
	
	private function spawn()
    {
		var row:Int = Math.round( Math.random() * 2);
        var x:Float = player.x + HXP.width;
		var y:Float = row * 16 + 56; 
		add(new GroundMonkey(x, y)); //TODO
		spawnTimer = 0.1;
    }
	
	private function changeSkyColor() 
	{
		var h:Int;
		h = Std.int( Math.random() * 360 + 1);
		var color = Color.hsv2Hex(h,255,110);
		HXP.screen.color = color; // sky color
	}
}