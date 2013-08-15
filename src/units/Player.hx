package src.units;

import com.haxepunk.Entity;
import com.haxepunk.graphics.Spritemap;
import com.haxepunk.HXP;
import com.haxepunk.utils.Input;
import com.haxepunk.utils.Key;
import defines.GV;
import flash.geom.Point;
import GameScene;
import utils.Color;

/**
 * ...
 * @author Godjam - QilinEggs
 */
class Player extends Entity
{
	private var sprite:Spritemap;
	private var velocity:Point;
	private var coolDown:Float;
	private var limitsMin:Point;
	private var limitsMax:Point;
	private var velocityStep:Point; // velocity increment
	private var velocityBase:Point; // base velocity
	public var hp:Float;
	
	public function new(x:Float, y:Float, xMin:Float, yMin:Float, xMax:Float, yMax:Float) 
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
		layer = GV.layerPlayer;
 
		// setup initial velocity
		velocity = new Point();
		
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
		
		//limits
		limitsMin = new Point(xMin, yMin);
		limitsMax = new Point(xMax, yMax);
		velocityStep = new Point(2, 2);
		velocityBase = new Point(0, 0);
		
		// hp
		hp = 10;
		GameScene.hud.setHpMax(Std.int(hp));
	}
	
	public function setVelocityStep(xStep:Float, yStep:Float) 
	{
		velocityStep = new Point(xStep, yStep);
	}
	
	public function setVelocityBase(xBase:Float, yBase:Float) 
	{
		velocityBase = new Point(xBase, yBase);
	}
	
	// keyboard input : velocity and shooting
    private function handleInput()
    {
        velocity.x = velocityBase.x;
		velocity.y = velocityBase.y;
 
		// check for continuous watching
        if (Input.check("left")) 
        {
            velocity.x -= velocityStep.x;
        }
 
        if (Input.check("right"))
        {
            velocity.x += velocityStep.x;
        }
		
        if (Input.pressed("up"))
        {
            velocity.y -= velocityStep.y;
        }
		
        if (Input.pressed("down"))
        {
            velocity.y += velocityStep.y;
        }
		
		if (Input.check("shoot"))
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
		if(coolDown <= 0) {
			scene.add(new Laser(x + width, y + height / 8));
			coolDown = 1; //TODO
			GameScene.camVibrator.vibrate(0.4);
			changeSkyColor();
		}
		else 
			coolDown -= HXP.elapsed;
	}
	
	private function move()
	{
		if (x + velocity.x < limitsMin.x || x+velocity.x+width > limitsMax.x)
			velocity.x = 0;
			
		if (y + velocity.y < limitsMin.y || y+velocity.y+height > limitsMax.y)
			velocity.y = 0;
			
		moveBy(velocity.x, velocity.y);
	}
	
	private function collideTest()
    {
		var e:Entity = collide(GV.enemyTag, x, y);
		if (e != null) {
			--hp;
			scene.remove(e);
			GameScene.hud.updateLife(Std.int(hp));
				
			if (hp <= 0) 
				GameScene.explosion.explode(centerX, centerY);
		}
	}
	
    override public function update()
    {
		// moove and shoot 
        handleInput();
		move();
		
		// collision test
		collideTest();
        
		// set current animation 
		setAnimations();
		
		// regen 
		regen();
	    
		super.update();
    }
	
	private function changeSkyColor() 
	{
		var h:Int;
		h = Std.int( Math.random() * 360 + 1);
		var color = Color.hsv2Hex(h,255,110);
		HXP.screen.color = color; // sky color
	}
	
	private function regen()
	{
		if(hp >0 && hp < 10)
			hp += 0.01;
	
		GameScene.hud.updateLife(Std.int(hp));
	}
	
}