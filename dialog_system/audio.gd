extends Node

@onready var music_player: AudioStreamPlayer = $MusicPlayer

func _ready() -> void:
	DialogManager.played_sound.connect(play_sound)

func play_sound(audio, volume = 0, pitch = 1):
	var new_player = AudioStreamPlayer.new()
	add_child(new_player)
	
	new_player.stream = audio
	new_player.volume_db = volume
	new_player.pitch_scale = pitch
	
	new_player.finished.connect(rem_player.bind(new_player))
	new_player.play()

func play_music(audio, volume = 0, pitch = 1, loop = false):
	if music_player.stream == audio and music_player.playing:
		return
	
	if audio is AudioStreamOggVorbis or audio is AudioStreamMP3:
			audio.loop = loop
	elif audio is AudioStreamWAV:
		audio.loop_mode = AudioStreamWAV.LOOP_FORWARD if loop else AudioStreamWAV.LOOP_DISABLED
	
	music_player.stream = audio
	music_player.volume_db = volume
	music_player.pitch_scale = pitch
	
	music_player.play()

func stop_music():
	music_player.stop()

func rem_player(player):
	player.queue_free()
