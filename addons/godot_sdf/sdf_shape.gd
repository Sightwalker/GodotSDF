class_name SDFShape
extends Node3D


# Base SDF Shape node
# Stores primitive type, transform, and parameters


enum PrimitiveType {
	SPHERE,
	BOX,
	CYLINDER,
	TORUS
}

@export var primitive_type : PrimitiveType = PrimitiveType.SPHERE
@export var radius : float = 1.0
@export var size : Vector3 = Vector3.ONE
@export var transform_matrix : Transform3D = Transform3D.IDENTITY

func _ready():
	# Initialize or update transform and parameters as needed
	pass
