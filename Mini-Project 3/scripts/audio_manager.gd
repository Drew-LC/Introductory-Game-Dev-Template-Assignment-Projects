extends Node

# The audio files for the music tracks must be toggled as Loop enabled for it to loop!

#Onready variables for the nodes.
@onready var bgm: AudioStreamPlayer = $BGM
#@onready var amb: AudioStreamPlayer = $AMB

# In any scene, call on AudioManager.play_music(name) to start playing the music with the name parameter.
# To "stop" the music, add a new clip called "Silence" and give it an audio file that is just silence, and make it change to "Silence".
func play_music(audio : String) -> void:
	if not bgm.playing:
		bgm.play()
	bgm.get_stream_playback().switch_to_clip_by_name(audio)

# In any scene, call on AudioManager.play_sound(name) to play a sound effect with the name parameter.
func play_sound(audio : String) -> void:
	get_node("SFX/" + audio).play()

# In any scene, call on AudioManager.play_sound_random_pitch(name) to play a sound effect with the
# name parameter at a random pitch from 0.75 to 1.25.
func play_sound_random_pitch(audio : String) -> void:
	get_node("SFX/" + audio).pitch_scale = randf_range(0.75, 1.25)
	get_node("SFX/" + audio).play()

# In any scene, call on AudioManager.stop_sound(name) to stop a sound effect with the name parameter.
func stop_sound(audio : String) -> void:
	get_node("SFX/" + audio).stop()

# In any scene, call on AudioManager.play_ambience(name) to start playing the music with the name parameter.
# Ditto in terms of making a silent ambience to "stop" any ambience.
#func play_ambience(audio : String) -> void:
	#if not amb.playing:
		#amb.play()
	#amb.get_stream_playback().switch_to_clip_by_name(audio)
