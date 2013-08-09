package ;

import com.haxepunk.HXP;
import com.haxepunk.graphics.Image;
import com.haxepunk.Scene;
import com.haxepunk.Entity;
import src.FollowCam;
import src.Player;
import src.Ground;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class GameScene extends Scene
{	
	private var ground: Ground; 
	private var player:Player;
	private var followCam:FollowCam;
	private var spawnTimer:Float;
	
	override public function begin() 
	{
		// add background 
		ground = new Ground(0, 0);
		add(ground);
		
		// add player
		player = new Player(100, 50);
		add(player);
		
		// add follow cam and stick it to the player
		followCam = new FollowCam(player);
		add(followCam);
		
		// 10 sec before the begin of spawning enemies
		spawnTimer = 0;
		
		super.begin();
	}
	
	override public function update() 
	{
        spawnTimer -= HXP.elapsed;
        if (spawnTimer < 0)
            spawn();
			
        super.update();
    }
 
    private function spawn()
    {
        var x:Float = player.x + HXP.width;
		var y:Float = Math.random() * 3 + 50; 
        add(new GroundMonkey(x, y)); //TODO
        spawnTimer = 1;
    }
}