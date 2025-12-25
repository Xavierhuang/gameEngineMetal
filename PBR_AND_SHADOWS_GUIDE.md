# PBR Materials & Shadow Mapping Guide

## What is PBR (Physically Based Rendering)?

**PBR** is a rendering technique that simulates how light interacts with materials in the real world. Instead of using arbitrary values like "glossiness," PBR uses physically accurate properties.

### Current System (Phong Lighting)
- Uses `glossiness` (arbitrary value)
- Not physically accurate
- Materials look different under different lighting

### PBR System
- Uses **metallic** (0-1: non-metal to metal)
- Uses **roughness** (0-1: smooth to rough)
- Uses **albedo** (base color/diffuse texture)
- Materials look consistent across different lighting conditions
- More realistic appearance

### PBR Material Properties

1. **Albedo** (Base Color)
   - The base color of the material
   - For metals: dark/black
   - For non-metals: the actual color

2. **Metallic** (0.0 - 1.0)
   - 0.0 = Dielectric (plastic, wood, ceramic, skin)
   - 1.0 = Metal (gold, silver, iron)
   - Controls how much the material reflects vs absorbs light

3. **Roughness** (0.0 - 1.0)
   - 0.0 = Mirror (perfectly smooth)
   - 1.0 = Matte (completely rough)
   - Controls how sharp or blurry reflections are

4. **Normal Map** (Optional)
   - Adds surface detail without geometry
   - Makes flat surfaces look bumpy

5. **Ambient Occlusion** (Optional)
   - Adds shadows in crevices
   - Makes objects look more grounded

## What is Shadow Mapping?

**Shadow Mapping** is a technique to render shadows in real-time 3D graphics.

### How It Works

1. **Shadow Pass**: Render the scene from the light's perspective
   - Create a depth map (shadow map)
   - Store the closest distance to the light for each pixel

2. **Main Pass**: Render the scene from the camera's perspective
   - For each pixel, check if it's closer to the light than what's in the shadow map
   - If closer = in light
   - If farther = in shadow

### Visual Result
- Objects cast shadows on other objects
- Adds depth and realism
- Makes scenes look more three-dimensional

## Wow Demo Scene Plan

A "wow demo" should showcase:
1. **Multiple materials** with different properties
2. **Realistic lighting** with shadows
3. **Dynamic camera** to view from different angles
4. **Interesting composition** (spheres, cubes, models)

### Demo Scene Setup

```
Scene: "PBR Showcase"
├── Ground Plane (rough concrete material)
├── Metallic Sphere (gold, smooth)
├── Plastic Sphere (red, medium roughness)
├── Wooden Cube (rough, non-metallic)
├── Samus Model (with PBR materials)
├── Directional Light (sun-like, casts shadows)
└── Orbiting Camera (rotates around scene)
```

### Material Examples

1. **Gold Metal**
   - Metallic: 1.0
   - Roughness: 0.1 (very smooth)
   - Albedo: Dark yellow/brown

2. **Red Plastic**
   - Metallic: 0.0
   - Roughness: 0.3
   - Albedo: Bright red

3. **Rough Concrete**
   - Metallic: 0.0
   - Roughness: 0.9
   - Albedo: Gray

4. **Polished Wood**
   - Metallic: 0.0
   - Roughness: 0.4
   - Albedo: Brown

## Implementation Steps

### Phase 1: PBR Material System
1. Update `MaterialData` struct to include metallic and roughness
2. Create PBR fragment shader using Cook-Torrance BRDF
3. Create PBR material class
4. Update existing materials to use PBR

### Phase 2: Shadow Mapping
1. Create shadow map texture and render target
2. Implement shadow pass (render from light's view)
3. Update main pass to sample shadow map
4. Add shadow bias to prevent shadow acne

### Phase 3: Wow Demo Scene
1. Create new scene with multiple objects
2. Apply different PBR materials
3. Add directional light with shadows
4. Add orbiting camera component

## Technical Details

### PBR Shader (Cook-Torrance BRDF)
- Uses Fresnel-Schlick approximation
- Uses Normal Distribution Function (GGX/Trowbridge-Reitz)
- Uses Geometry Function (Smith's method)
- Energy conserving (physically accurate)

### Shadow Mapping
- Uses directional light (sun-like)
- Shadow map resolution: 2048x2048 (adjustable)
- Uses PCF (Percentage Closer Filtering) for soft shadows
- Shadow bias to prevent self-shadowing artifacts

