package ;

import com.haxepunk.HXP;
import com.haxepunk.Scene;
import gui.HUD;
import utils.CameraVibrator;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class GameScene extends Scene
{
		
	// explosions generator
	public static var explosion:Explosion =	new Explosion();
	// camera shaker
	public static var camVibrator:CameraVibrator = new CameraVibrator();
	// HUD
	public static var hud:HUD = new HUD(10, 0);
	
	// init minimal world
	override public function begin() 
	{
		
		
		// add explosion emitter
		add(explosion);
		
		// add cam vibrator
		add(camVibrator);
		
		// add HUD
		add(hud);
		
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