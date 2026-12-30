extends Area2D

@onready var timer: Timer = $Timer

var clicks        = 0 #number of clicks in the 5 seconds
var height: float = 0.0 #target/target height calculated by -POWER * clicks + position.y(current y position)
var speed: float  = 50.0 #default speed the pudding travels upwards to until it reaches FRIC_DIST(where it slows down at the end)

var is_moving: bool = false #checks whether sprite is moving so that clicks don't get counted after the timer is stopped

const POWER: float     = 10 #how far each click takes the sprite, used for height variable
const FRIC: float      = 50.0 #used to slow down sprite within FRIC_DIST
const FRIC_DIST: float = 50.0 #the range at the end of the total height where speed is reduced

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
	if not is_moving:
		return
		
	if is_moving:
		var dist_left: float = position.y - height #the distance left to target height
		if dist_left <= FRIC_DIST: #if the slow-down-range is here
			speed = move_toward(speed, 10.0, FRIC * delta) #makes speed gradually slow down to 10.0 pixels per sec in FRIC_DIST
			
		position.y = move_toward(position.y, height, speed * delta) #y position of sprite when moving
		
	if position.y == height: #if sprite reaches target height
		is_moving = false
		speed = 0.0 #terminates 10.0 slow speed from (func _process)
		print("tsk, nvm yayy") #this is depressing sometimes... but it worked!!!
		
#I hope I learneddd
