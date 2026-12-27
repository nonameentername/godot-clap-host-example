extends Node2D

var nekobi: AudioPluginHostInstance


func _ready():
	AudioPluginHostServer.plugin_ready.connect(_on_plugin_ready)


func _update_cutoff(value: float):
	nekobi.set_input_parameter(2, value)


func _update_resonance(value: float):
	nekobi.set_input_parameter(3, value)


func _update_volume(value: float):
	nekobi.set_input_parameter(7, value)


func _on_plugin_ready(instance_name: String):
	nekobi = AudioPluginHostServer.get_instance(instance_name)
	if nekobi == null:
		return

	_update_volume(75.0)
	_update_cutoff(15.0)
	_update_resonance(30.0)

	nekobi.note_on(0, 0, 48, 100)

	var tween = get_tree().create_tween()
	tween.parallel().tween_method(_update_cutoff, 15.0, 90.0, 4.0)
	tween.parallel().tween_method(_update_resonance, 30.0, 85.0, 4.0)

	await get_tree().create_timer(4.0).timeout

	nekobi.note_off(0, 0, 48)

	await get_tree().create_timer(1.0).timeout
	_update_cutoff(60.0)
	_update_resonance(50.0)

	for note in [48, 52, 55, 60]:
		nekobi.note_on(0, 0, note, 100)
		await get_tree().create_timer(0.35).timeout
		nekobi.note_off(0, 0, note)
		await get_tree().create_timer(0.1).timeout
