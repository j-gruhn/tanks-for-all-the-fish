extends Area2D
class_name Fish

enum FishType {FISH_A, FISH_B, FISH_C, FISH_D}#, GARBAGE }

@export var fish_type: FishType = FishType.FISH_A

@onready var ui = get_node("/root/Main/UI/HUD")
@onready var score = get_node("/root/Main/UI/HUD/ScoreLabel")

var fish_sprites = [
	preload("res://art/fish_a.png"),
	preload("res://art/fish_b.png"),
	preload("res://art/fish_c.png"),
	preload("res://art/fish_d.png")
]

var dragging: bool = false
var drag_offset = Vector2()
var mouse_inside: bool = false
var selectable: bool = true

var speed = 150

func _ready():
	# Set the sprite based on type
	$Sprite2D.texture = fish_sprites[fish_type]
	
	var collision_shape = $CollisionShape2D
	if not collision_shape.shape:
		collision_shape.shape = RectangleShape2D.new()
	
	collision_shape.position = $Sprite2D.position
	
	var sprite_size = $Sprite2D.texture.get_size()
	var padding = Vector2(10, 10)
	collision_shape.shape.size = sprite_size + padding
	
	z_index = 2
	
	position.x = -200
	position.y = 100 + randi_range(150, 350)
	
	monitoring = true
	monitorable = true
	selectable = true
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

func _process(delta):
	
	if position.y >= 250 and position.y <= 450:
		position.x += speed * delta
	elif dragging == false and (position.y < 250 or position.y > 450):
		## skeleton
		selectable = false
	
	
	if position.x > get_viewport().size.x + 50:
		queue_free()
		
	if dragging:
		global_position = get_global_mouse_position() + drag_offset
		
	

func get_item_type():
	return fish_type
	
func _on_mouse_entered():
	mouse_inside = true
	#print("Mouse entered: ", name)

func _on_mouse_exited():
	mouse_inside = false
	#print("Mouse exited: ", name)

func _unhandled_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and selectable == true:
		if event.pressed and mouse_inside:
			dragging = true
			drag_offset = global_position - get_global_mouse_position()
			#print("Started dragging: ", name)
			get_viewport().set_input_as_handled()
		elif not event.pressed:
			if dragging:
				pass
				#print("Stopped dragging: ", name)
			dragging = false
			
		
#func _draw():
	## Draw collision shape outline for debugging
	#var collision = $CollisionShape2D
	#if collision and collision.shape is RectangleShape2D:
		#var rect_shape = collision.shape as RectangleShape2D
		#var rect = Rect2(
			#collision.position - rect_shape.size/2, 
			#rect_shape.size
		#)
		#draw_rect(rect, Color.RED, false, 3.0)
