extends Control

var current_message: Control

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func set_current_message(message: Control):
	current_message = message

func _on_close_button_up() -> void:
	hide()

func _on_copy_text_button_up() -> void:
	var string_to_copy = ""
	for child in current_message.get_node("PanelContainer/MarginContainer/HBoxContainer/VBoxContainer").get_children():
		if child is Label:
			string_to_copy = child.text
	DisplayServer.clipboard_set(string_to_copy)
	hide()

func _on_reply_button_up() -> void:
	pass
