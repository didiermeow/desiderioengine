extends Node2D

@onready var health_bar = $HUD/Control/Stats/Health/HealthBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health_bar.value_changed.connect(_update_icons)
	health_bar.resized.connect(_update_icons.bind(health_bar.value))
	await get_tree().process_frame
	_update_icons(health_bar.value)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _update_icons(value: float) -> void:
	var ratio := clampf(inverse_lerp(health_bar.min_value,health_bar.max_value,value),0.0,1.0)
	$HUD/Control/Stats/Health/HealthBar/Icons.position.x = (health_bar.size.x * ratio) - ($HUD/Control/Stats/Health/HealthBar/Icons.size.x * 0.5)
