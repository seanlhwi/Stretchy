extends Area2D

@onready var timer: Timer = $Timer
@onready var animated_2d: AnimatedSprite2D = $AnimatedSprite2D

var clicks        = 0 #number of clicks in the 5 seconds
var height: float = 0.0 #target/target height calculated by -POWER * clicks + position.y(current y position)
var speed: float  = 600.0 #default speed the pudding travels upwards to until it reaches FRIC_DIST(where it slows down at the end)

var is_moving: bool = false #checks whether sprite is moving so that clicks don't get counted after the timer is stopped
var is_jig: bool    = false #checks if jiggle is happening

var dist_left: float = position.y - height #checks how much pixels until target height

const POWER: float     = 30 #how far each click takes the sprite, used for height variable
const FRIC: float      = 50.0 #used to slow down sprite within FRIC_DIST
const FRIC_DIST: float = 100.0 #the range at the end of the total height where speed is reduced

#animations
const SQUASH  = Vector2(1.3, 0.7) #squash values
const STRETCH = Vector2(0.5, 1.5) #stretch values
const NORMAL  = Vector2(1.0, 1.0) #default values
const JIG_1   = Vector2(1.1, 0.9) #jiggle value 1
const JIG_2   = Vector2(0.9, 1.1) #jiggle value 2

#choosing type and speed of animations
var target_trans = NORMAL #which transformation the sprite goes to from SQUASH, STRETCH, and NORMAL
var scale_speed = 0.0 #speed of transformatino for target_trans


#Clicks.....................................................................................................................................................................................................
func _input(event: InputEvent) -> void: #takes input events other than mouse clicks(?) honestly need to research more...
	if event.is_action_pressed("space"):
		if timer.is_stopped() and not is_moving: #makes sure timer only starts when at start of scene, or at the end 
			timer.start() 
			print("spam space lucy")
		
		if not timer.is_stopped(): #if timer is running
			clicks+= 1 #adds one to clicks every time space is pressed when timer != 0.0
			print("ellas: ", clicks) #how to display data and words in string


#Gets Target Height.........................................................................................................................................................................................
func _on_timer_timeout() -> void: #when timer = 0.0
	print("lulla: ", clicks)
	height = -POWER * clicks + position.y #calculates target height based on the total clicks, and a POWER variable that is free for change
	is_moving = true #makes sure that no more spaces are registered, when in combination with the (func _input) above
	

#Animations and Movement....................................................................................................................................................................................
func _process(delta: float) -> void: #calculates smthn like physics process? need to research more too... GDscript is still hard for a complete rookie...
	if is_jig:
		return #makes sure the function doesn't constantly overwrite while jiggle animation is playing
	
	if not timer.is_stopped() and not is_moving: #when the sprite is going down
		target_trans = SQUASH
		scale_speed = 0.2
	
	if timer.is_stopped() and is_moving and position.y != height: #when the sprite is going up
		target_trans = STRETCH
		scale_speed = 5.0
		
		if dist_left <= FRIC_DIST: #when the sprite is in the slow-down-zone
			speed = move_toward(speed, 10.0, FRIC * delta) #modifies speed from (current speed) to (10.0) by a factor of (FRIC * delta)
			
		position.y = move_toward(position.y, height, speed * delta) #moves sprite from (position.y) to (height) at velocity of (speed * delta)
		
	if timer.is_stopped() and is_moving and position.y == height: # when the sprite reaches its target height
		speed = 0.0 #completely stops speed from 10.0 to 0.0
		print("tsk, nvm yayy")
		is_jig = true #makes sure that the function doesn't constantly overwrite the jiggle animation
		play_tween() #plays tween function below for jiggle
		
	animated_2d.scale.x = move_toward(animated_2d.scale.x, target_trans.x, scale_speed * delta) #moves the x scale gradually
	animated_2d.scale.y = move_toward(animated_2d.scale.y, target_trans.y, scale_speed * delta) #moves the y scale gradually
	

#Tweens... .................................................................................................................................................................................................
func play_tween():
	var tween = get_tree().create_tween()
	tween.tween_property(animated_2d, "scale", JIG_1, 0.1) #tween makes (aniamted_2d) change its (scale) to the value of Vector2 (JIG_1) in (0.1) seconds
	tween.tween_property(animated_2d, "scale", JIG_2, 0.1)
	tween.tween_property(animated_2d, "scale", JIG_1, 0.1)
	tween.tween_property(animated_2d, "scale", NORMAL, 0.1)

#I hope I learneddd
