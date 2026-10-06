extends AudioStreamPlayer

const LEVELMUSIC = preload("res://global/sleepyMiki_001.ogg")


func play_music(music: AudioStream, volume = -5.0):
	stream = music
	volume_db = volume
	play()
	
	
func play_level_music():
	play_music(LEVELMUSIC)
