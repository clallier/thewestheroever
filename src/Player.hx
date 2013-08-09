package src;
import com.haxepunk.Entity;
import com.haxepunk.graphics.Spritemap;
import com.haxepunk.utils.Input;
import com.haxepunk.utils.Key;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Player extends Entity
{
	private var sprite:Spritemap;
	private var velocity:Float;
	
	public function new(x:Float, y:Float) 
	{
		super(x, y);
		
		// create a new spritemap (image, frameWidth, frameHeight)
        sprite = new Spritemap("gfx/WestHero.png", 14, 32);
		setHitbox(12, 32);
        // define animations by passing frames in an array
        sprite.add("idle", [0]);
        // we set a speed to the walk animation
        sprite.add("walk", [1, 2, 3, 2], 5);
        // tell the sprite to play the idle animation
        sprite.play("idle");
		
		graphic = sprite;
 
        // defines left and right as arrow keys and ZQSD controls
        Input.define("left", 	[Key.LEFT, 	Key.Q]);
        Input.define("right", 	[Key.RIGHT, Key.D]);
		Input.define("up", 		[Key.UP, 	Key.Z]);
        Input.define("down", 	[Key.DOWN, 	Key.S]);
		Input.define("shoot", 	[Key.SPACE, Key.E]);
		velocity = 0;
		type = "hero";
	}
	
	// sets velocity based on keyboard input
    private function handleInput()
    {
        velocity = 0;
 
        if (Input.check("left"))
        {
            velocity = -2;
        }
 
        if (Input.check("right"))
        {
            velocity = 2;
        }
		
		if (Input.pressed("shoot"))
		{
			scene.add(new Laser(x + width, y + height / 8));
		}
    }
	
	private function setAnimations()
    {
        if (velocity == 0)
        {
            // we are stopped, set animation to idle
            sprite.play("idle");
        }
        else
        {
            // we are moving, set animation to walk
            sprite.play("walk");
 
            // this will flip our sprite based on direction
            if (velocity < 0) // left
            {
                sprite.flipped = true;
            }
            else // right
            {
                sprite.flipped = false;
            }
        }
    }
 
    public override function update()
    {
        handleInput();
		
        moveBy(velocity, 0);
 
        setAnimations();
 
        super.update();
    }
	
}