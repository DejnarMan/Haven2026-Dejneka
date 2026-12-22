extends Control
var escapemenu_enabled :bool= false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape") and not escapemenu_enabled:
		visible = true
		escapemenu_enabled = true
		%Slime.paneled = true
		%Slime.state = "Paused"
		for enemy in get_tree().get_nodes_in_group("enemies"):
			enemy.escape(true)
	elif Input.is_action_just_pressed("escape") and escapemenu_enabled:
		visible = false
		escapemenu_enabled = false
		%Slime.paneled = false
		%Slime.state = "Encounter"
		for enemy in get_tree().get_nodes_in_group("enemies"):
			enemy.escape(false)
func _on_continue_pressed() -> void:
	if escapemenu_enabled:
		visible = false
		escapemenu_enabled = false
		for enemy in get_tree().get_nodes_in_group("enemies"):
			enemy.escape(false)


func _on_settings_pressed() -> void:
	pass # Replace with function body.


func _on_save__exit_pressed() -> void:
	if escapemenu_enabled:
		get_tree().quit()
