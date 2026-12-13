extends Node

func _ready() -> void:
	var script = r'
bob "hi alice"
alice "hi bob"
'

	var dialo_script = DialogScript.new()
	print(dialo_script.parse(script))
	
	#var scene = DialogScene.new(preload("uid://c0ujwhucg08mr"), "typewriter", 50)
	#var godette = DialogCharacter.new("Godette", Color("#478CBF"), 0, preload("uid://cgkcy0b3pmkrg"), true)
	#
	#godette.say("Hello and welcome to Ren'GD!")
	#godette.say("You can find the code for this dialog in [code]dialog.gd[/code]")
	#
	#scene.play()
