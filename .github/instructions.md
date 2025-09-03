Godot SDF Plugin Instructions
============================

## Project Overview
This plugin adds 3D Signed Distance Field (SDF) shape nodes to Godot 4.x, enabling alternative rendering of objects using raymarching and compute shaders. It supports dynamic and static SDFs, hierarchical composition, and seamless integration with Godot's Node3D workflow.

## Goals
- Render multiple SDF objects in 3D scenes using compute shaders (Vulkan, RenderingDevice).
- Output SDF rendering to a texture for display in the scene and editor.
- Store SDF data in hierarchical structures (octree, combiners).
- Support dynamic composition (union, subtract, intersect, smooth operations).
- Hybrid evaluation: simple shapes in shader, complex/static shapes baked.
- Efficient data packing (storage buffers, 3x4 matrices, instancing).
- Raymarching optimizations: octree traversal, early exit, adaptive step count, LOD.
- Flexible material system for SDF surfaces.
- Editor tools for visualization and editing.
- Coexistence with traditional mesh nodes.

## Requirements
- Godot 4.x (latest recommended)
- GDScript (tabs for indentation)
- Vulkan backend
- RenderingDevice API for compute work
- Compute shaders must start with `#[compute]` (Godot 4.4+)

## Architecture
- **SDFShape Node**: Base node for SDF primitives (sphere, box, etc.).
- **DynamicSDFShape Node**: Node for combinable SDFs (union, subtract, etc.).
- **SDFManager Node**: Collects SDFs, dispatches compute work, manages buffers.
- **SDFMaterial Resource**: Defines surface properties for SDFs.
- **EditorPlugin**: Custom inspectors, gizmos, and visualization tools.

## Data Structures
- Hierarchical SDF composition (tree/octree).
- Storage buffers for shape data (not textures).
- Efficient parameter packing (matrices, instancing).

## Rendering Pipeline
1. Collect SDF nodes in the scene.
2. Pack SDF data into storage buffers.
3. Dispatch compute shader for raymarching (output to texture).
4. Display texture in scene and editor.
5. Support hybrid baking for static elements.

## Optimization Techniques
- Octree traversal for raymarching.
- Early exit when ray leaves bounds.
- Distance field gradients for step sizing.
- Screen-space adaptive step count.
- Automatic LOD based on distance.

## Editor Integration
- Visualize SDFs in the editor (gizmos, previews).
- Custom inspectors for SDF parameters.
- Tools for editing and combining SDFs.

## Compatibility
- SDF nodes interact with Node3D workflow.
- SDF objects can coexist with MeshInstance3D nodes.
- Option to toggle SDF rendering per object.

## Development Guidelines
- Use tabs for indentation in all GDScript files.
- Compute shaders must start with `#[compute]` for compatibility.
- Document all new features and changes here.

## Updating Instructions
After each major change or feature addition, update this file to reflect new requirements, architecture, or guidelines.
