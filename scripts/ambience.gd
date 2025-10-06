extends AudioStreamPlayer2D

const ambience = preload("res://assets/audio/ambience.mp3")

func _play_music(music: AudioStream, volume = 0.0):
	if stream == music:
		return
	stream = music
	volume_db = volume
	play()
	
func _play_ambience():
	_play_music(ambience)
