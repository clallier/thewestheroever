package src;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Backdrop;
import com.haxepunk.graphics.Graphiclist;
import com.haxepunk.graphics.Tilemap;
import defines.Vars;

/**
 * Ground - a background entity, just draw the background of the first scene
 * @author Godjam - QilinEggs
 */
class Ground extends Entity
{
	private var bg0:Backdrop;
	private var bg1:Backdrop;
	private var tiles:Tilemap;
	
	public function new(x:Float, y:Float, w:Float, h:Float) 
	{
		super(x, y);
		
		//bg 0
		bg1 = new Backdrop("gfx/bg0.png", true, false);
		bg1.scrollX = 0.1; //TODO
		addGraphic(bg1);
		
		//bg 1
		bg1 = new Backdrop("gfx/bg1.png", true, false);
		bg1.y = 16; //TODO
		bg1.scrollX = 0.2; //TODO
		addGraphic(bg1);
		
		// ground
		tiles = new Tilemap("gfx/GroundTiles.png", Std.int(w) * 16, 480, 16, 16);
		tiles.setRect(0, 4, Std.int(w), Std.int(h), 2); //TODO
		addGraphic(tiles);
		
		layer = Vars.layerBackground;
	}
	
}