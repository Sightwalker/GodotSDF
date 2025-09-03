@tool
extends EditorPlugin

# Godot SDF Plugin main script

var sdf_manager_scene = preload("res://addons/godot_sdf/sdf_manager.tscn")



func _enter_tree():
	# Register custom types, add editor tools, etc.
	add_custom_type("SDFShape", "Node3D", preload("res://addons/godot_sdf/sdf_shape.gd"), preload("res://addons/godot_sdf/icon.svg"))
	add_custom_type("DynamicSDFShape", "Node3D", preload("res://addons/godot_sdf/dynamic_sdf_shape.gd"), preload("res://addons/godot_sdf/icon.svg"))

	# Register gizmo for SDFShape
	var gizmo_plugin = preload("res://addons/godot_sdf/sdf_shape_gizmo.gd").new()
	add_node_3d_gizmo_plugin(gizmo_plugin)

## SDFPreviewDock registration removed. SDFRenderer will be used for SDF visualization.


func _exit_tree():
	# Unregister custom types
	remove_custom_type("SDFShape")
	remove_custom_type("DynamicSDFShape")

	# Remove gizmo plugin (if needed)
