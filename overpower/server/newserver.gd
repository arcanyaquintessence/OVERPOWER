extends Node

const E_PLAYER = preload("res://overpower/entities/player/e_player.tscn")

@onready var world:World = $World
@onready var session:NetworkSession = $NetworkSession

@onready var ip_input: LineEdit = $IPInput
@onready var btn_host_server: Button = $HostServer
@onready var btn_join_server: Button = $JoinServer
@onready var btn_disconnect: Button = $Disconnect
@onready var lbl_status: Label = $Status

var spawned_peers:Dictionary[int, int] = {}

func _ready() -> void:
	ECS.world = world
	world.initialize()
	
func _process(dt: float) -> void:
	if session.network_sync == null: return
	world.process(dt, "first")
	world.process(dt, "input")
	world.process(dt, "gameplay")
	world.process(dt, "ui")
	world.process(dt, "debug")
	world.process(dt, "last")

func _physics_process(dt: float) -> void:
	if session.network_sync == null: return
	world.process(dt, "physics")

func _init_plr(peer_id:int)->void:
	if spawned_peers.has(peer_id): return
	var plr:Entity = E_PLAYER.instantiate()
	plr.name = str(peer_id)
	world.add_entity(plr, [CN_NetworkIdentity.new(peer_id)])
	spawned_peers[peer_id] = plr.id
