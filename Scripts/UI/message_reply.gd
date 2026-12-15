extends Control


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	pass

func set_reply_text(text: String):
	var text_label = Label.new()
	text_label.name = "ReplyLabel"
	text_label.add_theme_font_size_override("font_size", 14)
	if text != "":
		text_label.text = text
	else:
		text_label.text = ""
	text_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	text_label.set_h_size_flags(Control.SIZE_EXPAND_FILL)
	$PanelContainer/MarginContainer/HBoxContainer/VBoxContainer.add_child(text_label)
	$PanelContainer/MarginContainer/HBoxContainer/VBoxContainer.move_child($PanelContainer/MarginContainer/HBoxContainer/VBoxContainer.get_node("ReplyLabel"), 0)
