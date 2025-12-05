extends CanvasLayer

@onready var label: Label = $MarginContainer/HBoxContainer/Label

#handeles the coin text 
func set_score(value:int) -> void:
	label.text = str(value)
	show_coin_pop("+1")

#a function to add a text when picking a coin
func show_coin_pop(text:String) ->void:
	var pop_text = Label.new()
	pop_text.text = text
	pop_text.add_theme_color_override("font color", Color())
	pop_text.add_theme_font_size_override("font_size",32)
	add_child(pop_text)
	
	pop_text.global_position=label.global_position
	
	var tween = create_tween()
	tween.tween_property(pop_text, "modulate:a", 0.0, 0.8)
	tween.tween_property(pop_text, "position:y", pop_text.position.y - 30, 0.8)
	tween.finished.connect(pop_text.queue_free)
