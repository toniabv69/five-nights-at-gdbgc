extends Control

const message_scene = preload("res://Scenes/UI/new_message.tscn")
const message_reply_scene = preload("res://Scenes/UI/message_reply.tscn")
var current_message_being_replied_to: Control
@export var user: Node

#func add_message(username: String, timestamp: String, message_content: Array, profile_picture: Texture):
	#var scroll_container = $Messages/ScrollContainer
	#
	#if scroll_container.get_v_scroll_bar().value == scroll_container.get_v_scroll_bar().max_value:
		#scroll_container.set_deferred("scroll_vertical", scroll_container.get_v_scroll_bar().max_value)
	#
	#for child in get_node("../../ScrollContainer/VBoxContainer").get_children():
		#if child.name == name:
			#get_node("../../ScrollContainer/VBoxContainer").move_child(child, 0)	
	#
	#var message = message_scene.instantiate()
	#var control = $Messages/ScrollContainer/VBoxContainer/Control
	#scroll_container.get_node("VBoxContainer").remove_child(control)
	#$Messages/ScrollContainer/VBoxContainer.add_child(message)
	#message.set_username(username)
	#message.set_timestamp(timestamp)
	#message.set_message_content(message_content)
	#message.set_profile_picture(profile_picture)
	#$Messages/ScrollContainer/VBoxContainer.add_child(control)
	#return message
	
func add_new_message(username: String, timestamp: String, message_content: Array, profile_picture: Texture):
	var scroll_container = $Messages/ScrollContainer
	
	if scroll_container.get_v_scroll_bar().value == scroll_container.get_v_scroll_bar().max_value:
		scroll_container.set_deferred("scroll_vertical", scroll_container.get_v_scroll_bar().max_value)
	
	for child in get_node("../../ScrollContainer/VBoxContainer").get_children():
		if child.name == name:
			get_node("../../ScrollContainer/VBoxContainer").move_child(child, 0)	
	
	var message = message_scene.instantiate()
	var control = $Messages/ScrollContainer/VBoxContainer/Control
	scroll_container.get_node("VBoxContainer").remove_child(control)
	$Messages/ScrollContainer/VBoxContainer.add_child(message)
	message.set_username(username)
	message.set_timestamp(timestamp)
	message.set_message_content(message_content)
	message.set_profile_picture(profile_picture)
	$Messages/ScrollContainer/VBoxContainer.add_child(control)
	#for child in $Messages/ScrollContainer/VBoxContainer.get_children():
		#print(child)
	await get_tree().create_timer(0.1).timeout
	$Messages/ScrollContainer.set_deferred("scroll_vertical", $Messages/ScrollContainer.get_v_scroll_bar().max_value)
	return message
	
func set_current_message_being_replied_to(new_message: Control):
		current_message_being_replied_to = new_message

func _on_textbox_text_submitted(new_text: String) -> void:
	if $Textbox.text != "":
		$Textbox.clear()
		$Textbox.call_deferred("edit")
		var message = await add_new_message(CurrentNightData.username, Utils.transform_current_time_to_timestamp(), [new_text], CurrentNightData.profile_picture)
		user.animatronic.apply_message_sent_effect(message)
		current_message_being_replied_to = null

func receive_message(username: String, timestamp: String, message_content: Array, profile_picture: Texture):
	add_new_message(username, timestamp, message_content, profile_picture)
	
