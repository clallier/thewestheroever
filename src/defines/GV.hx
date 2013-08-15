package defines;

/**
 * Global Values
 * @author Godjam - QilinEggs
 */
class GV
{
	// layers
	public inline static var layerBackground:Int = 5;
	public inline static var layerBullets:Int = 4;
	public inline static var layerPlayer:Int = 3;
	public inline static var layerEnemy:Int = 2;
	public inline static var layerGui:Int = 1;
	
	// cam
	public inline static var camSpeed:Float = 2;		// px / cycle
	public inline static var camOffset:Float = 0.1; 	// in %
	
	
	// collision tags
	public inline static var enemyTag:String = "enemy";
	public inline static var laserTag:String = "laser";
	
}