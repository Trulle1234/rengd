extends Node

func _ready() -> void:
	var scene = DialogScene.new()
	var bob = DialogCharacter.new("Bob", Color.HOT_PINK, 0, preload("uid://dqu1inaiobtp0"), true)
	
	scene.set_def_anim("typewriter", 50)
	scene.add_audio("rossini", preload("uid://dh47yocpdc8xh"))
	
	scene.set_bg(preload("uid://qcxqiaabamom"))
	bob.say("What is ur name?")
	
	scene.play_sound("rossini", -20)
	
	scene.input("", func(player_name):
		bob.set_var("name", player_name[0].to_upper() + player_name.substr(1))
	)
	
	bob.say(func(): return "Hello there " + bob.get_var("name") + "!")
	
	scene.play()
