extends Node



func play(audio:AudioStream, single = false) -> void:
	if not audio:
		return
	
	if single:
		stop()
	
	for player:AudioStreamPlayer in get_children():
		
		if not player.playing:
			player.stream = audio
			player.play()
			break



func play_offect(audio:AudioStream, base_volume_db:float=0, base_pitch_scale:float = 1 , single = false) ->void:
	if not audio:
		return
	
	if single:
		stop()
	
	for player:AudioStreamPlayer in get_children():
		
		if not player.playing:
			player.stream = audio
			player.volume_db = base_volume_db + randf_range(-3,3)
			player.pitch_scale = base_pitch_scale + randf_range(0.7,1.3)
			player.play()
			break


func stop() -> void:
	for player:AudioStreamPlayer in get_children():
		player.stop()
