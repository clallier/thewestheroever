package gui;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Stamp;
import com.haxepunk.utils.Draw;
import defines.Vars;
import flash.display.BitmapData;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class LifeBar extends Entity
{

	private var bar:Stamp;
	private var hpMax:Int;
	
	public function new(x:Float=0, y:Float=0) 
	{
		super(x, y);
		this.hpMax = 10;
		
		updateLifeBar(hpMax);
		bar.scrollX = bar.scrollY = 0;
		graphic = bar;
		layer = Vars.layerGui;
	}
	
	public function setHpMax(hpMax:Int)
	{
		this.hpMax = hpMax;
		updateLifeBar(hpMax);
	}
	
	public function updateLifeBar(hpCur)
	{
		var w = 50, h = 5, x = 14, y=3;
		var picture:BitmapData = new BitmapData(w+x, h+y+2, true, 0);
		Draw.setTarget(picture);
		
		//text
		Draw.text("life", 0, 0, {size:8, color:0x222222});
		
		// outline rect
		//top
		Draw.line(x+1, 	y, 	 x+w-2, y, 0xb3b2b2);
		//down
		Draw.line(x+1, 	y+h, x+w-2, y+h, 0xb3b2b2);
		//left
		Draw.line(x, 	y+1, x,   y+h-1, 0xb3b2b2);
		//right
		Draw.line(x+w-1,y+1, x+w-1,y+h-1, 0xb3b2b2);
		
		// shadow bar
		Draw.line(x+1, y+h+1, x+w-2, y+h+1, 0xd5d5d5);
		
		// life bar
		if(hpMax != 0) {
			var p = Std.int(hpCur / hpMax * w) - 2;
			if (p < 0)	p = 0;
			Draw.rect(x+1, y+1, p, h-1, 0x16e032);
		}
		
		bar = new Stamp(picture);
		bar.scrollX = bar.scrollY = 0;
		graphic = bar;
	}
	
	
}