extends Node3D

func _process(_delta: float) -> void:
	
	if $Area3D.monitoring and $Area3D.overlaps_body(get_tree().get_first_node_in_group("GameLogic")):
		get_tree().call_group("GameLogic","Checkpointt")
		$Area3D.monitoring = false
