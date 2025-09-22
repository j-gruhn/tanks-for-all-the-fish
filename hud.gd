extends Control

@onready var score_label = $ScoreLabel
@onready var piranhas = [$PiranhaButton/Piranha1, $PiranhaButton/Piranha2, $PiranhaButton/Piranha3]
@onready var piranha_button = $PiranhaButton

var score = -40
var piranhas_remaining = 3

func _ready():
	#update_score_display()
	piranha_button.pressed.connect(_on_piranha_button_clicked)

func _on_piranha_button_clicked():
	if piranhas_remaining > 0:
		piranhas_remaining -= 1
		piranhas[piranhas_remaining].visible = false

func add_score(points):
	score += points
	update_score_display()

func update_score_display():
	score_label.text = str(score)
