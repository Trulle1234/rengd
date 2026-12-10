extends Node

func _ready() -> void:
	var scene = DialogScene.new()
	var godette = DialogCharacter.new("Godette", Color("#478CBF"), 0, preload("uid://cgkcy0b3pmkrg"), true)
	scene.set_def_anim("typewriter", 50)
	
	godette.say("Hello and welcome to Ren'GD!")
	godette.say("Hello and welcome to Ren'GD!")
	godette.say("Hello and welcome to Ren'GD!")
	
	scene.play()
	
	await DialogManager.finished
	DialogManager.print_history()
