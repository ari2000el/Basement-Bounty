extends Node

var score = 0
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var label: Label = $MarginContainer/HBoxContainer/Label

#adds the score of how many coins was collected
func add_score():
	score += 1
	canvas_layer.set_score(score)
	
