extends Node

var microphone_active := false
var voice_enabled := true

var capture: AudioEffectCapture

func _ready() -> void:
	# A implementação de transmissão por voz exige transporte WebRTC ou VoIP.
	# Este módulo fornece a integração local de microfone para o protótipo.
	if not ProjectSettings.has_setting("audio/driver/enable_input"):
		ProjectSettings.set_setting("audio/driver/enable_input", true)
	capture = AudioEffectCapture.new()
	var bus_index := AudioServer.get_bus_index("Voice")
	if bus_index == -1:
		AudioServer.add_bus()
		bus_index = AudioServer.bus_count - 1
		AudioServer.set_bus_name(bus_index, "Voice")
	AudioServer.add_bus_effect(bus_index, capture)

func set_voice_active(active: bool) -> void:
	microphone_active = voice_enabled and active

func set_voice_enabled(enabled: bool) -> void:
	voice_enabled = enabled
	if not enabled:
		microphone_active = false
