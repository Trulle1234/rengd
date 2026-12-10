extends RefCounted
class_name DialogScene

var sprites = {}
var audios = {}
var variables = {}
var labels = {}

var default_bg_anim
var default_bg_anim_speed

# initializes scene with background
func _init(bg_texture = null, def_anim = null, def_anim_speed = 20, def_bg_anim = null, def_bg_anim_speed = 1) -> void:
	DialogManager.def_anim = def_anim
	DialogManager.def_anim_speed = def_anim_speed
	default_bg_anim = def_bg_anim
	default_bg_anim_speed = def_bg_anim_speed
	
	DialogManager.enqueue(DialogManager.set_background.bind(bg_texture))

# tell dialog manager to say something
func say(message, wait_for_advance = true, anim = null, anim_speed = null):
	DialogManager.enqueue(DialogManager.say.bind(message, null, wait_for_advance, anim, anim_speed))

# sets a sprite as bg
func set_bg(sprite = null, anim = null, anim_speed = null):
	if not anim:
		anim = default_bg_anim
	if not anim_speed:
		anim_speed = default_bg_anim_speed
	
	var texture = sprite
	if sprite in sprites.keys():
		texture = sprites[sprite]
	
	DialogManager.enqueue(DialogManager.set_background.bind(texture, anim, anim_speed))

func play_sound(audio, volume = 0, pitch = 1):
	var audio_to_play = audio
	if audio in audios.keys():
		audio_to_play = audios[audio]
	
	DialogManager.enqueue(DialogManager.play_sound.bind(audio_to_play, volume, pitch))

func label(label_name, callback: Callable):
	labels[label_name] = callback

func jump(label_name):
	DialogManager.enqueue(func():
		DialogManager.commands.clear()
		DialogManager.insert_commands(labels[label_name])
	)

# opens a choice menue and returns the index of the selected choice
func choice(options, callback: Callable = Callable()):
	if not options:
		return
	
	DialogManager.enqueue(func():
		var index = await DialogManager.choice(options)
		
		if callback.is_valid():
			DialogManager.insert_commands(callback.bind(index))
	)

# opens a popup to take user input and returns their answer
func input(placeholder = "", callback: Callable = Callable()):
	DialogManager.enqueue(func():
		var ans = await DialogManager.input(placeholder)
		
		if callback.is_valid():
			DialogManager.insert_commands(callback.bind(ans))
	)

func branch(condition: Callable, on_true: Callable, on_false = null):
	run(func():
		if condition.call():
			on_true.call()
		elif on_false != null:
			on_false.call()
	)

# adds a sprite alias for a texture to the sprites dict
func add_sprite(s_name, texture):
	sprites[s_name] = texture

# adds an audio to audios dict
func add_audio(a_name, audio):
	audios[a_name] = audio

# creates or sets a scene var
func set_var(var_name, value):
	DialogManager.enqueue(func():
		variables[var_name] = value
	)

# gets the value of one of the scene vars
func get_var(var_name, default = null):
	return variables.get(var_name, default)

# executes a callback during playback
func run(callback: Callable):
	DialogManager.enqueue(func():
		DialogManager.insert_commands(callback)
	)

# wait for given time
func wait(time):
	DialogManager.enqueue(DialogManager._wait.bind(time))

func set_def_anim(animation, speed = 20):
	DialogManager.def_anim = animation
	DialogManager.def_anim_speed = speed

func set_def_bg_anim(animation, speed = 1):
	default_bg_anim = animation
	default_bg_anim_speed = speed

# runs the dialog managers play func
func play(start_label = null):
	if start_label != null:
		jump(start_label)
	
	DialogManager.play()
