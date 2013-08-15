package gui;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Stamp;
import com.haxepunk.graphics.Text;
import com.haxepunk.utils.Draw;
import defines.GV;
import flash.display.BitmapData;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class HUD extends Entity
{

	private var texture:Stamp;
	private var hpMax:Int;
	private var hpCur:Int;
	public var score:Int;
	
	override public function added () 
	{
		super.added();
		this.hpMax = 10;
		this.score = 0;
		updateGraphic(hpMax, score);
		layer = GV.layerGui;
	}
	
	public function setHpMax(hpMax:Int)
	{
		this.hpMax = hpMax;
		updateLife(hpMax);
	}
	
	
	public function incrementScore(incr:Int)
	{
		if (incr == 0)
			return;
			
		score += incr;
		updateGraphic(hpCur, score);
	}
	
	public function updateLife(hpCur:Int)
	{
		// if hp haven't changed
		if (this.hpCur == hpCur)
			return;
			
		updateGraphic(hpCur, score);
		
		// save hp value
		this.hpCur = hpCur;
	}
	
	private function updateGraphic(hpCur:Int, score:Int) {
		
		var w = 50, h = 5, x = 14, y=3;
		var buffer:BitmapData = new BitmapData(w+x+60, h+y+2, true, 0);
		Draw.setTarget(buffer);
		
		//life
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
		
		// score 
		Draw.text("score :" + score, 70, 0, {size:8, color:0x222222});
		
		
		texture = new Stamp(buffer);
		texture.scrollX = texture.scrollY = 0;
		graphic = texture;
	}
	
	
}