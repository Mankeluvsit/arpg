extends Node
class_name MapChunkStreamer

@export var chunk_size: int = 32
@export var active_radius: int = 2

var loaded_chunks: Dictionary = {}

func update_stream(center_world_position: Vector2) -> void:
	var center_chunk := Vector2i(floori(center_world_position.x / chunk_size), floori(center_world_position.y / chunk_size))
	var needed: Dictionary = {}
	for y in range(center_chunk.y - active_radius, center_chunk.y + active_radius + 1):
		for x in range(center_chunk.x - active_radius, center_chunk.x + active_radius + 1):
			needed[Vector2i(x, y)] = true
			if not loaded_chunks.has(Vector2i(x, y)):
				loaded_chunks[Vector2i(x, y)] = _load_chunk(Vector2i(x, y))

	for key in loaded_chunks.keys():
		if not needed.has(key):
			_unload_chunk(key)

func _load_chunk(chunk_coord: Vector2i) -> Dictionary:
	return {"coord": chunk_coord}

func _unload_chunk(chunk_coord: Vector2i) -> void:
	loaded_chunks.erase(chunk_coord)
