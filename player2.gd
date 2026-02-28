extends CharacterBody2D

const SPEED = 300.0

var tilemap: TileMapLayer

func _ready():
	tilemap = get_node("../TileMapLayer")  # correct path for your scene tree


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Mining actions
	if Input.is_action_pressed("ui_down") and is_on_floor():
		dig_down()

	elif Input.is_action_pressed("ui_left"):
		dig_left()
		$Sprite2D.rotation_degrees = 90

	elif Input.is_action_pressed("ui_right"):
		dig_right()
		$Sprite2D.rotation_degrees = -90
		
	else:
		$Sprite2D.rotation_degrees = 0

	# Movement
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		

	move_and_slide()
	

	
func dig_down():
	var tile_pos = get_player_tile()
	var below = tile_pos + Vector2i(0, 1)
	tilemap.set_cell(below, -1)


func dig_left():
	var tile_pos = get_player_tile()
	var left = tile_pos + Vector2i(-1, 0)
	tilemap.set_cell(left, -1)


func dig_right():
	var tile_pos = get_player_tile()
	var right = tile_pos + Vector2i(1, 0)
	tilemap.set_cell(right, -1)


func get_player_tile() -> Vector2i:
	var local_pos = tilemap.to_local(global_position)
	return tilemap.local_to_map(local_pos)
	
