extends AnimatedSprite2D

@export var key: String = "c"
@onready var animated_sprite: AnimatedSprite2D = $"."

var mouse_down: bool = false

func _ready():
	animated_sprite.play("idle")

func pudding():
	var is_pressed = mouse_down or (InputMap.has_action(key) and Input.is_action_pressed(key))
	
	if is_pressed:
		if animation != ("pudding down"):
			animated_sprite.play("pudding down")
			
	elif animation == "pudding down":
		animated_sprite.play("pudding up")
		
	elif animation == ("pudding up") and is_playing():
		return
	
	elif animation != "idle":
			animated_sprite.play("idle")

func _physics_process(_delta):
	pudding()
	
