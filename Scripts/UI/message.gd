extends Control

#var liked = false

func set_username(username: String):
	$PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/HBoxContainer/NameLabel.text = username
	
func set_timestamp(timestamp: String):
	$PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/HBoxContainer/TimeLabel.text = timestamp

func set_message_content(message_content: Array):
	var destination = $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer
	for entry in message_content:
		if entry is String:
			var text_label = Label.new()
			text_label.add_theme_font_size_override("font_size", 22)
			text_label.text = entry
			destination.add_child(text_label)
		elif entry is Image:
			var texture_rect = TextureRect.new()
			texture_rect.texture = ImageTexture.create_from_image(entry)
			texture_rect.expand_mode = TextureRect.EXPAND_KEEP_SIZE
			texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
			destination.add_child(texture_rect)
	
func set_profile_picture(profile_picture: Texture):
	$PanelContainer/MarginContainer/HBoxContainer/Control/MeshInstance2D/Image.texture = profile_picture

func get_message_text():
	for child in $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer.get_children():
		if child is Label:
			return child.text
	
#func _on_button_pressed() -> void:
	#DisplayServer.clipboard_set($MessageLabel.text)

func _on_panel_container_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		if event.get_button_index() == 1:
			var string_to_copy = ""
			for child in $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer.get_children():
				if child is Label:
					string_to_copy = child.text
			DisplayServer.clipboard_set(string_to_copy)
