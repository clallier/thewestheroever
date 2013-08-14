package ;

import com.haxepunk.HXP;
import com.haxepunk.Scene;
import flash.geom.Point;
import gui.CameraVibrator;
import src.FollowCam;
import src.Ground;
import src.units.Player;
import src.units.GroundMonkey;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class GameScene extends Scene
{
		
	// static explosions generator
	public static var explosion:Explosion =	new Explosion();
	public static var camVibrator:CameraVibrator = new CameraVibrator();
	
	// init minimal world
	override public function begin() 
	{
		
		
		// add explosion emitter
		add(explosion);
		
		// add cam vibrator
		camVibrator.setY( -8);
		add(camVibrator);
		
		//camera config 
		HXP.screen.scale = 4;
		
		super.begin();
	}
	
	override public function update() 
	{
		camVibrator.update();
        super.update();
    }
}