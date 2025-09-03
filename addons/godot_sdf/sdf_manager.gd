extends Node3D

# SDFManager: Collects SDFShapes, builds hierarchy, packs data for compute shader

class_name SDFManager

var sdf_shapes : Array = []
@export var packed_data : PackedFloat32Array = PackedFloat32Array()

func _ready():
	collect_sdf_shapes()
	pack_sdf_data()

func collect_sdf_shapes():
	sdf_shapes.clear()
	for child in get_children():
		if child is SDFShape or child is DynamicSDFShape:
			sdf_shapes.append(child)

func pack_sdf_data():
	# Example: pack each shape's parameters into a flat array
	packed_data.clear()
	for shape in sdf_shapes:
		if shape is SDFShape and shape.primitive_type == SDFShape.PrimitiveType.SPHERE:
			# Pack as [x, y, z, radius]
			packed_data.append(shape.global_transform.origin.x)
			packed_data.append(shape.global_transform.origin.y)
			packed_data.append(shape.global_transform.origin.z)
			packed_data.append(shape.radius)
		# Add support for other primitives as needed
