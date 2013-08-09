package ;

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
	
	override public function begin() 
	{
		ground = new Ground(0, 0);
		add(ground);
		player = new Player(100, 50);
		add(player);
		followCam = new FollowCam(player);
		add(followCam);
		
		super.begin();
	}
	
	override public function update() 
	{
		super.update();
	}
}