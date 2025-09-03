class_name DynamicSDFShape
extends Node3D


# Dynamic SDF Shape node for combinable SDFs
# Stores operation type and child shape references


enum OperationType {
	UNION,
	SUBTRACT,
	INTERSECT,
	SMOOTH_UNION,
	SMOOTH_SUBTRACT,
	SMOOTH_INTERSECT
}

@export var operation_type : OperationType = OperationType.UNION
var children : Array = [] # References to child SDFShapes

func _ready():
	# Collect child SDFShapes
	children = get_children()
