extends Node3D

const PLAYER_SCENE := preload("res://scenes/player.tscn")

@onready var address_input: LineEdit = $UI/Panel/Address
@onready var status_label: Label = $UI/Panel/Status

func _ready() -> void:
	multiplayer.peer_connected.connect(_peer_connected)
	multiplayer.peer_disconnected.connect(_peer_disconnected)
	spawn_player(1)

func _on_host_pressed() -> void:
	var error := NetworkManager.host()
	if error == OK:
		status_label.text = "Servidor iniciado na porta 27015"
		$UI/Panel/Host.disabled = true
		$UI/Panel/Join.disabled = true

func _on_join_pressed() -> void:
	var address := address_input.text.strip_edges()
	if address.is_empty():
		status_label.text = "Digite o IP do servidor"
		return
	var error := NetworkManager.join(address)
	if error == OK:
		status_label.text = "Conectando..."

func _peer_connected(id: int) -> void:
	status_label.text = "Jogador conectado: " + str(id)
	if multiplayer.is_server():
		spawn_player(id)

func _peer_disconnected(id: int) -> void:
	status_label.text = "Jogador desconectado: " + str(id)

func spawn_player(id: int) -> void:
	if has_node("Players/" + str(id)):
		return
	var player := PLAYER_SCENE.instantiate()
	player.name = str(id)
	player.position = Vector3(randf_range(-4.0, 4.0), 1.0, randf_range(-4.0, 4.0))
	$Players.add_child(player, true)
