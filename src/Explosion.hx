package ;
import com.haxepunk.Entity;
import com.haxepunk.graphics.Emitter;
import flash.display.BitmapData;
import com.haxepunk.utils.Ease;
import defines.Vars;
import com.haxepunk.graphics.Image;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Explosion extends Entity
{

	private var emitter:Emitter;
	
	override public function new() 
	{
		super();
		emitter = new Emitter (new BitmapData(2, 2, false, 0xFFFFFF), 2, 2);
		emitter.newType("explosion", [0]);
		
		// PARAMS :
		// 1: the type
		// 2: the initial angle
		// 3: the distance each particle will travel during it’s life
		// 4: the time to live of our particle (in secs) 
		// 5: the angle range (360 means it emits from the initial angle to 360)
		// 6: the distance range(in px?) 
		// 7: the time range (in s)
		// 8: the Ease method
		emitter.setMotion("explosion", 0, 15, 0.5, 360, -5, 1, Ease.quadOut);
		//emitter.setColor //TODO!
		emitter.setAlpha("explosion", 1, 0.1);
		graphic = emitter;
		layer = Vars.layerParticles;
	}
	
	public function explode(x:Float, y:Float, particles:UInt = 20 )
	{
		for (i in 0...particles) {
			emitter.emit("explosion", x, y);
		}
	}
	
}