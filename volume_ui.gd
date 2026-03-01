extends Control

@onready var volume_slider = $HSlider
@onready var master_bus = AudioServer.get_bus_index("Master")
@onready var mute_checkbox = $CheckButton
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var current_db = AudioServer.get_bus_volume_db(master_bus)
	volume_slider.value = db_to_linear(current_db)
	mute_checkbox.button_pressed = AudioServer.is_bus_mute(master_bus)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Start_UI/Start_UI.tscn")
	pass # Replace with function body.


func _on_h_slider_value_changed(value: float) -> void:
	var db = linear_to_db(value)
	AudioServer.set_bus_volume_db(master_bus,db)
	pass # Replace with function body.


func _on_check_button_toggled(toggled_on: bool) -> void:
	AudioServer.set_bus_mute(master_bus,toggled_on)
	pass # Replace with function body.


func _on_save_pressed() -> void:
	get_tree().change_scene_to_file("res://Start_UI/Start_UI.tscn")
	pass # Replace with function body.
