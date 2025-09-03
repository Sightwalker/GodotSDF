extends Resource

# SDF Raymarching Compute Shader Resource
# Manages shader loading and dispatch via RenderingDevice

class_name SDFRaymarch

var shader_path := "res://addons/godot_sdf/sdf_raymarch.compute"

# Shader handle (RID)
var shader : RID = RID()


func load_shader():
	var rd := RenderingServer.get_rendering_device()
	# Load SPIR-V bytes
	var spirv_bytes : PackedByteArray = FileAccess.get_file_as_bytes(shader_path)
	var spirv : RDShaderSPIRV = RDShaderSPIRV.new()
	spirv.set_bytecode(spirv_bytes)
	shader = rd.shader_create_from_spirv(spirv)


func dispatch(output_image, sdf_data_buffer, width, height):
	var rd := RenderingServer.get_rendering_device()
	# Example pipeline setup (expand as needed)
	if shader == RID():
		load_shader()

	# Create pipeline
	var pipeline := rd.compute_pipeline_create(shader)

	# Bindings: SDF data buffer and output image
	var bindings := [sdf_data_buffer, output_image]

	# Create bind group
	var bind_group : RID = rd.bind_group_create(shader, 0, bindings)

	# Dispatch compute
	rd.compute_dispatch(pipeline, bind_group, int(width / 8), int(height / 8), 1)

	# Cleanup (optional)
	# rd.free(pipeline)
	# rd.free(bind_group)
