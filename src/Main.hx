package ;

import com.haxepunk.Engine;
import com.haxepunk.HXP;

/**
 * ...
 * @author Godjam - QilinEggs
 */

class Main extends Engine
{
	
	override public function init() {
#if debug
	HXP.console.enable();
#end
		
		HXP.scene = new GameScene();
		HXP.screen.scale = 4;
		//HXP.screen.angle = 30;
	}
	
	public static function main() {
		new Main();
	}
}
