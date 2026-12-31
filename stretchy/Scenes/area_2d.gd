extends Area2D

@onready var timer: Timer = $Timer
@onready var animated_2d: AnimatedSprite2D = $AnimatedSprite2D

var clicks        = 0 #number of clicks in the 5 seconds
var height: float = 0.0 #target/target height calculated by -POWER * clicks + position.y(current y position)
var speed: float  = 600.0 #default speed the pudding travels upwards to until it reaches FRIC_DIST(where it slows down at the end)

var is_moving: bool = false #checks whether sprite is moving so that clicks don't get counted after the timer is stopped

const POWER: float     = 30 #how far each click takes the sprite, used for height variable
const FRIC: float      = 50.0 #used to slow down sprite within FRIC_DIST
const FRIC_DIST: float = 100.0 #the range at the end of the total height where speed is reduced

const SQUASH  = Vector2(1.3, 0.7)
const STRETCH = Vector2(0.5, 1.5)
const NORMAL  = Vector2(1.0, 1.0)
const JIG_1   = Vector2(1.1, 0.9)
const JIG_2   = Vector2(0.9, 1.1)

var target_scale = NORMAL
var scale_speed = 0.0

func _input(event: InputEvent) -> void: #takes input events other than mouse clicks(?) honestly need to research more...
	if event.is_action_pressed("space"):
		if timer.is_stopped() and not is_moving: #makes sure timer only starts when at start of scene, or at the end 
			timer.start() 
			print("spam space lucy")
		
		if not timer.is_stopped(): #if timer is running
			clicks+= 1 #adds one to clicks every time space is pressed when timer != 0.0
			print("ellas: ", clicks) #how to display data and words in string

func _on_timer_timeout() -> void: #when timer = 0.0
	print("lulla: ", clicks)
	height = -POWER * clicks + position.y #calculates target height based on the total clicks, and a POWER variable that is free for change
	is_moving = true #makes sure that no more spaces are registered, when in combination with the (func _input) above
	
func _process(delta: float) -> void: #calculates smthn like physics process? need to research more too... GDscript is still hard for a complete rookie...
		
	if is_moving:
		var dist_left: float = position.y - height #the distance left to target height
		if dist_left <= FRIC_DIST: #if the slow-down-range is here
			speed = move_toward(speed, 10.0, FRIC * delta) #makes speed gradually slow down to 10.0 pixels per sec in FRIC_DIST
			
		position.y = move_toward(position.y, height, speed * delta) #y position of prite when moving
		
	if position.y == height: #if sprite reaches target height
		is_moving = false
		speed = 0.0 #terminates 10.0 slow speed from (func _process)
		print("tsk, nvm yayy") #this is depressing sometimes... but it worked!!!
		
	#squash and stretch
	if not timer.is_stopped() and not is_moving:
		target_scale = SQUASH
		scale_speed = 0.2
	
	elif timer.is_stopped() and is_moving:
		target_scale = STRETCH
		scale_speed = 5.0
	
	elif timer.is_stopped() and not is_moving:
		#target_scale = NORMAL
		#scale_speed = 3.0
		target_scale = JIG_1
		scale_speed = 5.0
		
		target_scale = JIG_2
		scale_speed = 5.0
		
		target_scale = JIG_1
		scale_speed = 5.0
		
		target_scale = NORMAL
		scale_speed = 5.0
		
		
		
	animated_2d.scale.x = move_toward(animated_2d.scale.x, target_scale.x, scale_speed * delta) #moves the x scale gradually
	animated_2d.scale.y = move_toward(animated_2d.scale.y, target_scale.y, scale_speed * delta) #moves the y scale gradually
		
#I hope I learneddd

#need to fix jiggle
