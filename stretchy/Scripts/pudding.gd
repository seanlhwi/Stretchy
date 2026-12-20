extends CharacterBody2D

@export var key: String = "c"

func _ready():
	$AnimatedSprite2D.key = key
	
