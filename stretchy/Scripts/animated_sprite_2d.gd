extends AnimatedSprite2D

@export var key: String = "c"
@onready var animated_sprite: AnimatedSprite2D = $"."

var pudding_up = false

func _ready():
	animated_sprite.play("idle")

func pudding():
	if Input.is_action_pressed(key):
		pudding_up = false
		if animation != ("pudding down"):
			animated_sprite.play("pudding down")
			
	elif Input.is_action_just_released(key):
		pudding_up = true
		animated_sprite.play("pudding up")
		
	elif animation == ("pudding up") and is_playing():
		pudding_up = true
	
	else:
		if pudding_up != false:
			animated_sprite.play("idle")
		

func _physics_process(_delta):
	pudding()
	
