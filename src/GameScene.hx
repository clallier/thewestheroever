package ;

import com.haxepunk.HXP;
import com.haxepunk.Scene;
import flash.geom.Point;
import gui.HUD;
import utils.CameraVibrator;
import defines.GV;
import Explosion;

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
	
	// world size
	private var size:Point;
	// tilesize
	private var k = GV.k; 
	
	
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
		
		size = new Point(7, 5);
		
		super.begin();
	}
	
	override public function update() 
	{
		camVibrator.update();
        super.update();
    }
}