package ;

import com.haxepunk.graphics.Image;
import com.haxepunk.Scene;
import com.haxepunk.Entity;
import src.Player;


/**
 * ...
 * @author Godjam - QilinEggs
 */
class GameScene extends Scene
{	
	private var player:Player;
	
	public function new() 
	{
		super();
	}
	
	override public function begin() 
	{
		player = new Player(100, 50);
		add(player);
		super.begin();
	}
	
	override public function update() 
	{
		super.update();
	}
}