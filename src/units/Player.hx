package src.units;
import com.haxepunk.Entity;
import com.haxepunk.graphics.Spritemap;
import com.haxepunk.math.Vector;
import com.haxepunk.utils.Input;
import com.haxepunk.utils.Key;
import com.haxepunk.HXP;
import defines.Vars;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Player extends Entity
{
	private var sprite:Spritemap;
	private var velocity:Vector;
	private var coolDown:Float;
	
	public function new(x:Float, y:Float) 
	{
		super(x, y);
		
		// create the hero spritemap
        sprite = new Spritemap("gfx/WestHero.png", 14, 32);
		setHitbox(12, 32);
        // define animations by passing frames in an array
        sprite.add("idle", [0]);
        // we set a speed to the walk animation
        sprite.add("walk", [1, 2, 3, 2], 5);
        // tell the sprite to play the idle animation
        sprite.play("idle");
		
		graphic = sprite;
		layer = Vars.layerPlayer;
 
		// setup initial velocity
		velocity = new Vector();
		
		// init cooldown
		coolDown = 0;
		
        // defines left and right as arrow keys and ZQSD controls
        Input.define("left", 	[Key.LEFT, 	Key.Q]);
        Input.define("right", 	[Key.RIGHT, Key.D]);
		Input.define("up", 		[Key.UP, 	Key.Z]);
        Input.define("down", 	[Key.DOWN, 	Key.S]);
		Input.define("shoot", 	[Key.SPACE, Key.E]);
		
		// collision type
		type = "hero";
	}
	
	// keyboard input : velocity and shooting
    private function handleInput()
    {
        velocity.x = 0;
		velocity.y = 0;
		coolDown -= HXP.elapsed;
 
        if (Input.check("left"))
        {
            velocity.x = -2;
        }
 
        if (Input.check("right"))
        {
            velocity.x = 2;
        }
		
        if (Input.check("up"))
        {
            velocity.y = -2;
        }
		
        if (Input.check("down"))
        {
            velocity.y = 2;
        }
		
		if (Input.pressed("shoot") && coolDown < 0)
		{
			shoot();
		}
    }
	
	private function setAnimations()
    {
		// stopped, set animation to idle
        if (velocity.length == 0) {
            sprite.play("idle");
        }
		
		// moving, set animation to walk
        else {
            sprite.play("walk");
        }
    }
	
	private function shoot() {
		scene.add(new Laser(x + width, y + height / 8));
		coolDown = 1; //TODO
	}
 
    public override function update()
    {
        handleInput();
		
        moveBy(velocity.x, velocity.y);
 
        setAnimations();
 
        super.update();
    }
	
}