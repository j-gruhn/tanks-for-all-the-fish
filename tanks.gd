extends Area2D
class_name Tanks


@export var zone_name: String = "Bucket"
@export var zone_color: Color = Color.BLUE
@export var correct_fish: int = 0

@onready var ui = get_node("/root/Main/UI/HUD")

var fish_in_zone: Array[Area2D] = []

func _ready():
	# Set the sprite based on type
	$Sprite2D.texture = load("res://art/tank.png")
	
	# Adjust collision shape based on sprite size if needed
	var sprite_size = $Sprite2D.texture.get_size()
	$CollisionShape2D.shape.size = sprite_size
	
	z_index = 1
	
	area_entered.connect(_on_fish_entered)
	area_exited.connect(_on_fish_exited)

func _on_fish_entered(fish: Area2D):
	if fish.has_method("get_item_type"):
		var fish_type = fish.get_item_type()
		if correct_fish == fish_type:
			fish_in_zone.append(fish)
			#print("Correct fish placed in ", zone_name)
			ui.add_score(10)
			# Add visual feedback, points, etc.
		else:
			pass
			#print("Wrong fish type in ", zone_name)
			# Maybe reject it or give feedback

func _on_fish_exited(fish: Area2D):
	if fish in fish_in_zone:
		fish_in_zone.erase(fish)
		#print("Fish removed from ", zone_name)
		ui.add_score(-10)
