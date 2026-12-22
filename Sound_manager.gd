extends Node
var playing = false
func play_sound(sound:String,volume:float) -> void:
	if playing == false:
		playing = true
		var sfx = AudioStreamPlayer.new()
		var stream = load(sound)
		sfx.set_stream(stream)
		sfx.volume_db = volume
		#sfx.set_loop(loop)
		add_child(sfx)
		sfx.play()
		
