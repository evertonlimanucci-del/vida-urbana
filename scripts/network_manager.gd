extends Node

var peer: ENetMultiplayerPeer
const PORT := 27015
const MAX_PLAYERS := 32

var players := {}

func host(port: int = PORT) -> Error:
	peer = ENetMultiplayerPeer.new()
	var error := peer.create_server(port, MAX_PLAYERS)
	if error != OK:
		return error
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(_peer_connected)
	multiplayer.peer_disconnected.connect(_peer_disconnected)
	print("Servidor iniciado na porta ", port)
	return OK

func join(address: String, port: int = PORT) -> Error:
	peer = ENetMultiplayerPeer.new()
	var error := peer.create_client(address, port)
	if error != OK:
		return error
	multiplayer.multiplayer_peer = peer
	multiplayer.connected_to_server.connect(_connected)
	multiplayer.connection_failed.connect(_connection_failed)
	return OK

func stop() -> void:
	if multiplayer.multiplayer_peer:
		multiplayer.multiplayer_peer.close()
	multiplayer.multiplayer_peer = null

func _peer_connected(id: int) -> void:
	print("Jogador entrou: ", id)

func _peer_disconnected(id: int) -> void:
	print("Jogador saiu: ", id)
	if multiplayer.is_server():
		get_tree().call_group("players", "remove_player", id)

func _connected() -> void:
	print("Conectado ao servidor")

func _connection_failed() -> void:
	print("Falha ao conectar")
