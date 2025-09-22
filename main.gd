extends Node2D

@export var fish_scene = preload("res://fish.tscn")
@export var tank_scene = preload("res://tanks.tscn")

@onready var score = get_node("/root/Main/UI/HUD/ScoreLabel")

var timer = Timer.new()

func _ready():
	place_tanks()

	add_child(timer)
	timer.wait_time = 2.0
	timer.timeout.connect(_spawn_item)
	timer.start()
	

func _process(delta):
	timer.wait_time = max(2.0 - float(score.text)/250.0, 0.50)
	print(timer.wait_time)

func _spawn_item():
	var fish = fish_scene.instantiate()
	fish.fish_type = randi() % 4
	add_child(fish)

func place_tanks():
	#
	for i in range(4):		
		var tank = tank_scene.instantiate()
		tank.position = Vector2(150 + (250 * i), 200)
		tank.correct_fish = Fish.FishType.values()[i]
		add_child(tank)
		
		var fish = fish_scene.instantiate()
		fish.fish_type = i
		add_child(fish)
		fish.position = Vector2(-25 + (250 * i), -75)
		
		
