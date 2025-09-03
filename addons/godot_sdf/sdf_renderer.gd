@tool
extends Node3D

# SDFRenderer: Renders SDFs to a texture using compute shader and displays in the 3D viewport

@export var sdf_raymarch : SDFRaymarch = null
var viewport : SubViewport = null
var mesh_instance : MeshInstance3D = null
var sdf_manager : SDFManager = null

func _ready():
	# Create a SubViewport for SDF rendering
	viewport = SubViewport.new()
	viewport.size = Vector2i(512, 512)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(viewport)
	
	sdf_manager = get_parent()
	
	# Create a quad mesh to display the SDF texture
	var quad_mesh = QuadMesh.new()
	quad_mesh.size = Vector2(4, 4)
	mesh_instance = MeshInstance3D.new()
	mesh_instance.mesh = quad_mesh
	mesh_instance.transform.origin = Vector3(0, 0, 0)
	add_child(mesh_instance)

	# Create a material using the viewport texture
	var mat = StandardMaterial3D.new()
	mat.albedo_texture = viewport.get_texture()
	mesh_instance.set_surface_override_material(0, mat)

	update_sdf()

func update_sdf():
	if sdf_manager and sdf_raymarch:
		var width = viewport.size.x
		var height = viewport.size.y
		var output_image = viewport.get_texture().get_rid()
		var rd = RenderingServer.get_rendering_device()
		var sdf_data_bytes = sdf_manager.packed_data.to_byte_array()
		if sdf_data_bytes.size() == 0:
			return # Skip if no SDF data
		var sdf_data_buffer = rd.storage_buffer_create(sdf_data_bytes.size(), sdf_data_bytes)
		sdf_raymarch.dispatch(output_image, sdf_data_buffer, width, height)
