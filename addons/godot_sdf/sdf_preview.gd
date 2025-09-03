@tool
extends Control

# SDFPreview: Renders SDF to a texture using compute shader for editor visualization in the dock

var preview_texture : Texture2D = null
var viewport : SubViewport = null
var tex_rect : TextureRect = null
var sdf_raymarch : SDFRaymarch = null
var sdf_manager : SDFManager = null

func _ready():
	# Create a SubViewport for rendering the SDF preview
	viewport = SubViewport.new()
	viewport.size = Vector2i(256, 256)
	add_child(viewport)

	# Create a TextureRect to display the preview
	tex_rect = TextureRect.new()
	tex_rect.texture = viewport.get_texture()
	tex_rect.size = viewport.size
	tex_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tex_rect.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tex_rect.size_flags_vertical = Control.SIZE_EXPAND_FILL
	add_child(tex_rect)

	update_preview()

func update_preview():
	if sdf_manager and sdf_raymarch:
		# Pack SDF data and dispatch compute shader
		var width = viewport.size.x
		var height = viewport.size.y

		# Get the output image RID from the viewport texture
		var output_image = viewport.get_texture().get_rid()

		# Prepare SDF data buffer (example, you may need to create a StorageBuffer)
		var rd = RenderingServer.get_rendering_device()
		var sdf_data_bytes = sdf_manager.packed_data.to_byte_array()
		var sdf_data_buffer = rd.storage_buffer_create(sdf_data_bytes.size(), sdf_data_bytes)

		# Dispatch compute shader
		sdf_raymarch.dispatch(output_image, sdf_data_buffer, width, height)
