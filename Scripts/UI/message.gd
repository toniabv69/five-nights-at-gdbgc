extends Control

#var liked = false
var message_replied_to: Control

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
			text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			text_label.set_h_size_flags(Control.SIZE_EXPAND_FILL)
			destination.add_child(text_label)
		elif entry is Image:
			var texture_rect = TextureRect.new()
			texture_rect.texture = ImageTexture.create_from_image(entry)
			texture_rect.expand_mode = TextureRect.EXPAND_KEEP_SIZE
			texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
			destination.add_child(texture_rect)
	
func set_profile_picture(profile_picture: Texture):
	$PanelContainer/MarginContainer/HBoxContainer/Control/MeshInstance2D/Image.texture = profile_picture

func set_reply():
	pass

func get_message_text():
	for child in $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer.get_children():
		if child is Label:
			return child.text
	return null
	
#func _on_button_pressed() -> void:
	#DisplayServer.clipboard_set($MessageLabel.text)

func _on_panel_container_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		#if event.get_button_index() == 1:
			#if message_replied_to != null:
				#
		if event.get_button_index() == 2:
			var message_options: Control = get_node("../../../../../../../MessageOptions")
			message_options.set_current_message(self)
			message_options.global_position = get_global_mouse_position()
			message_options.show()
