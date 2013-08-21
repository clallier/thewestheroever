package ;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Backdrop;
import defines.GV;
import com.haxepunk.HXP;
import src.Laser;
import utils.Color;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class DarkSky extends Entity
{
	var cd:Float;
	
	public function new(x:Float, y:Float, w:Float, h:Float) 
	{
		super(x, y);
		var k:Int = GV.k;// tilesize
		
		//bg 0
		var bg:Backdrop = new Backdrop("gfx/stars1.png", true, true);
		bg.scrollY = 1.6;
		addGraphic(bg);
		
		//bg 1
		bg = new Backdrop("gfx/stars2.png", true, true);
		bg.scrollY = 0.16;
		addGraphic(bg);
		
		cd = 0;
	}
	
	
	override public function update()
	{
		if (cd < 0) {
			Color.fadeSkyColor(0xff000000);
			cd = 0;
		}
		
		if (HXP.screen.color == 0xff000000)
			return;
		
		if (cd == 0)
			cd = 1;
			
		cd -= 0.1;
	}

	
}