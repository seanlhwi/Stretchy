extends Area2D

@export var key: String = "c"
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	$AnimatedSprite2D.key = key

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			animated_sprite.mouse_down = true
			print("lucy x ella")
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed:
			animated_sprite.mouse_down = false
			
#HIIIIIII
