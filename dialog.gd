extends Node

func _ready() -> void:
	var scene = DialogScene.new(preload("uid://c0ujwhucg08mr"), "typewriter", 50)
	var godette = DialogCharacter.new("Godette", Color("#478CBF"), 0, preload("uid://cgkcy0b3pmkrg"), true)
	
	godette.say("Hello and welcome to Ren'GD!")
	godette.say("You can find the code for this dialog in [code]dialog.gd[/code]")
	
	scene.play()
