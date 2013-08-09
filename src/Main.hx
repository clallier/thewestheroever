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
		HXP.scene = new GameScene();
		HXP.screen.scale = 4;
		//HXP.screen.angle = 30;

		super.init();
		//HXP.console.enable();
	}
	
	public static function main() {
		new Main();
	}
}
