extends EditorNode3DGizmoPlugin

# Gizmo plugin placeholder for SDFShape. Mesh visualization removed.

func _init():
	pass

func _has_gizmo(node):
	return node is SDFShape

func _redraw(gizmo):
	# True SDF visualization will be handled by SDFPreview using compute shader.
	pass

func _get_gizmo_name():
	return "SDF Shape Gizmo"