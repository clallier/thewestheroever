package src;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Tilemap;
import defines.Vars;
/**
 * ...
 * @author Godjam - QilinEggs
 */
class Ground extends Entity
{
	private var tiles:Tilemap;
	
	public function new(x:Float, y:Float) 
	{
		super(x, y);
		tiles = new Tilemap("gfx/GroundTiles.png", 800, 480, 16, 16);
		tiles.setRect(0, 4, 100, 3, 2);
		tiles.setRect(0, 3, 100, 1, 1);
		tiles.setRect(0, 2, 100, 1, 0);
		graphic = tiles;
		layer = Vars.layerBackground;
	}
	
}