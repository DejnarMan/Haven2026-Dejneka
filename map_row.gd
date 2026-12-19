extends HBoxContainer
@onready var button1 := $TextureButton
@onready var button2 := $TextureButton2
@onready var button3 := $TextureButton3
@onready var button4 := $TextureButton4

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("map_rows")
	enable_buttons(false)
	


func enable_buttons(status):
	button1.disabled = not status
	button2.disabled = not status
	button3.disabled = not status
	button4.disabled = not status


func _button_1_pressed() -> void:
	match button1.button_type:
		"Enemy":
			Global.encounter_type_rand = randi_range(0,len(Enemies.ENCOUNTERS)-1)
		"Shop":
			print("Shop")
		"Elite":
			print("Elite")
	encountering(button1.button_type)

func _button_2_pressed() -> void:
	match button2.button_type:
		"Enemy":
			Global.encounter_type_rand = randi_range(0,len(Enemies.ENCOUNTERS)-1)
		"Shop":
			print("Shop")
		"Elite":
			print("Elite")
	encountering(button2.button_type)


func _button_3_pressed() -> void:
	match button3.button_type:
		"Enemy":
			Global.encounter_type_rand = randi_range(0,len(Enemies.ENCOUNTERS)-1)
		"Shop":
			print("Shop")
		"Elite":
			print("Elite")
	encountering(button3.button_type)


func _button_4_pressed() -> void:
	match button4.button_type:
		"Enemy":
			Global.encounter_type_rand = randi_range(0,len(Enemies.ENCOUNTERS)-1)
		"Shop":
			print("Shop")
		"Elite":
			print("Elite")
	encountering(button4.button_type)

func encountering(type):
	enable_buttons(false)
	var enemies = get_tree().get_nodes_in_group("enemies")
	for enemy in enemies:
		enemy.new_enc(type)
	
	
	
	
	
	
