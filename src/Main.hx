package ;

import com.haxepunk.Engine;
import com.haxepunk.HXP;
import levels.Fail;
import levels.Intro;
import levels.Win;

import levels.Level1;
import levels.Level2;
import levels.Level3;
/**
 * ...
 * @author Godjam - QilinEggs
 */
class Main extends Engine
{
	
	override public function init() {
		
		super.init();
		HXP.scene = new Win ();
		
#if debug
		HXP.console.enable();
#end
	}
	
	public static function main() {
		new Main();
	}
}
