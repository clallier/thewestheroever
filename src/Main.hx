package ;

import com.haxepunk.Engine;
import com.haxepunk.HXP;
import levels.Level2;
import levels.Level1;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Main extends Engine
{
	
	override public function init() {
		HXP.scene = new Level2 ();
		super.init();
		
#if debug
		HXP.console.enable();
#end
	}
	
	public static function main() {
		new Main();
	}
}
