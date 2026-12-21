extends Node
func play_sound(sound:String,volume:float):
	var sfx = AudioStreamPlayer.new()
	if not sfx.playing:
		var stream = load(sound)
		sfx.set_stream(stream)
		sfx.volume_db = volume
		add_child(sfx)
		sfx.play()
