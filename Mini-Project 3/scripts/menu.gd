extends Control

var gameplay = "uid://cgf04uiltipup"
var hub = "uid://bfdiu6jhkrary"
@export var popup: Control

func _on_play_pressed() -> void:
	AudioManager.play_music("Track2")
	AudioManager.play_sound("Pop")
	get_tree().change_scene_to_file(gameplay)

func _on_settings_pressed() -> void:
	popup.show()

func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file(hub)

# TTS additions. Normally would not be done in menu.gd, but in its own script file.

var voices = DisplayServer.tts_get_voices_for_language("en")
var voice_id = voices[1]

func _on_play_mouse_entered() -> void:
	DisplayServer.tts_speak(tr("KEY_PLAY"), voice_id)

func _on_settings_mouse_entered() -> void:
	DisplayServer.tts_speak(tr("KEY_SETTING"), voice_id)

func _on_credits_mouse_entered() -> void:
	DisplayServer.tts_speak(tr("KEY_CREDIT"), voice_id)

func _on_quit_mouse_entered() -> void:
	DisplayServer.tts_speak(tr("KEY_QUIT"), voice_id)

# Language additions. Normally would not be done in menu.gd, but in its own script file.

func _on_english_pressed() -> void:
	TranslationServer.set_locale("en")

func _on_german_pressed() -> void:
	TranslationServer.set_locale("de")

func _on_vietnamese_pressed() -> void:
	TranslationServer.set_locale("vi")

# Audio adjustment additions. Normally would not be done in menu.gd, but in its own script file.

@export var music_slider: HSlider
@export var sound_slider: HSlider

func _ready() -> void:
	AudioManager.play_music("Track1")
	music_slider.value = GlobalStats.bgm_volume
	sound_slider.value = GlobalStats.sfx_volume

func _on_music_slider_value_changed(value: float) -> void:
	var bgm_bus_index := AudioServer.get_bus_index("BGM")
	AudioServer.set_bus_volume_db(bgm_bus_index, linear_to_db(music_slider.value))
	GlobalStats.bgm_volume = music_slider.value

func _on_sound_slider_value_changed(value: float) -> void:
	var bgm_sfx_index := AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(bgm_sfx_index, linear_to_db(sound_slider.value))
	GlobalStats.sfx_volume = sound_slider.value
