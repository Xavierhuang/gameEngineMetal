# Metal Render Pipeline - Game Engine

A high-performance 3D game engine built from scratch in Swift using Apple's Metal graphics API. This engine features physically-based rendering (PBR), advanced lighting, model loading, and interactive character selection.

## Features

### Core Rendering
- **Metal Graphics Pipeline**: Custom render pipeline built on Metal for maximum performance
- **3D Rendering**: Full 3D scene support with perspective projection
- **Model Loading**: Support for `.obj` model files with texture mapping
- **Material System**: Flexible material system supporting multiple rendering modes

### Physically Based Rendering (PBR)
- **Cook-Torrance BRDF**: Industry-standard physically-based rendering
- **Material Properties**: Albedo, Metallic, and Roughness parameters
- **Energy Conservation**: Proper light reflection and scattering
- **Fresnel-Schlick Approximation**: Realistic view-dependent reflectivity
- **Normal Distribution Function (NDF)**: Microsurface detail simulation
- **Geometry Function**: Self-shadowing of microfacets

### Lighting
- **Point Lights**: Multiple dynamic point lights with intensity, color, and range
- **Ambient Lighting**: Configurable ambient lighting with metallic-aware adjustments
- **Light Manager**: Centralized light management system

### Interactive Features
- **Character Selection**: Click-to-select characters with visual feedback
- **Real-time Scaling**: Scale characters individually or globally using keyboard input
- **Mouse Picking**: Accurate screen-space to world-space coordinate conversion
- **Debug Camera**: Free-look camera with WASD movement and mouse look

### Scene Management
- **Entity-Component System**: Flexible GameObject and Component architecture
- **Scene System**: Multiple scene support with easy switching
- **Transform System**: Position, rotation, and scale transformations

### Developer Tools
- **Resource Caching**: Efficient caching for shaders, textures, materials, and meshes
- **Input System**: Keyboard and mouse input handling
- **Time Management**: Delta time and frame rate tracking

## Screenshots

![PBR Showcase](./dev-log/part-16/4.jpg)

## Getting Started

### Requirements
- macOS 10.15+ or iOS 13+
- Xcode 12+
- Metal-capable device

### Building
1. Open `Game Engine.xcodeproj` in Xcode
2. Select your target device
3. Build and run (⌘R)

### Controls
- **WASD**: Move camera
- **Mouse**: Look around
- **Left Click**: Select/deselect characters
- **= / +**: Increase character scale
- **-**: Decrease character scale
- **A**: Select all characters
- **D**: Deselect all characters

## Project Structure

```
Game Engine/
├── Core/              # Engine core (Engine, Time, Math, Preferences)
├── Display/           # Rendering and view management
├── Entities/          # GameObject, Components, Scene system
├── Graphics/          # Graphics utilities, textures, rendering pipeline
├── Material/          # Material system and built-in materials
├── Mesh/              # Mesh loading and built-in meshes
├── Shader/            # Metal shaders (vertex and fragment)
├── Input/             # Keyboard and mouse input
├── Lighting/          # Light data structures
├── Managers/          # Camera, Light, and Scene managers
└── Testing Objects/   # Demo scenes and prefabs
```

## Dev Log

- [Part 1: Setting up the basic Render Pipeline](./dev-log/part-1/README.md)
- [Part 2: Draw a simple Triangle in the Screen](./dev-log/part-2/README.md)
- [Part 3: Vertex and Fragment Shaders](./dev-log/part-3/README.md)
- [Part 4: Vertex Descriptors](./dev-log/part-4/README.md)
- [Part 5: Game Object, Libraries and Renderer](./dev-log/part-5/README.md)
- [Part 6: Transform, Components, MeshRenderer](./dev-log/part-6/README.md)
- [Part 7: 3D Affine Transformation Matrices](./dev-log/part-7/README.md)
- [Part 8: Scenes](./dev-log/part-8/README.md)
- [Part 9: Index Buffers](./dev-log/part-9/README.md)
- [Part 10: Camera and View Matrix](./dev-log/part-10/README.md)
- [Part 11: 3D Perspective Projection Matrix](./dev-log/part-11/README.md)
- [Part 12: Nested Model Matrices](./dev-log/part-12/README.md)
- [Part 13: Materials, Multiple Render Pipeline Descriptors and States](./dev-log/part-13/README.md)
- [Part 14: UVs, Loading and Sampling Textures](./dev-log/part-14/README.md)
- [Part 15: Loading and Rendering .OBJ Models](./dev-log/part-15/README.md)
- [Part 16: Lighting, Ambient, Diffuse and Specular](./dev-log/part-16/README.md)

## Recent Additions

### PBR Materials
- Implemented Cook-Torrance BRDF for physically-accurate rendering
- Support for metallic and dielectric materials
- Texture-based and color-based PBR materials
- Multiple built-in material presets (gold, copper, chrome, plastic, wood, etc.)

### Character Selection System
- Screen-space mouse picking with depth sorting
- Visual feedback for selected characters
- Individual and batch character scaling
- Optimized selection algorithm with distance-based tolerance

### Advanced Scenes
- **SamusArmyScene**: 100-character grid with interactive selection
- **PBRShowcaseScene**: Demonstration of various PBR materials
- **SamusPBRScene**: PBR materials applied to 3D models

## Technical Details

### PBR Implementation
The PBR system uses the Cook-Torrance microfacet BRDF model:
- **Normal Distribution**: Trowbridge-Reitz (GGX) distribution
- **Geometry Function**: Smith's method with Schlick-GGX approximation
- **Fresnel**: Schlick's approximation for view-dependent reflectivity
- **Energy Conservation**: Proper handling of metallic vs. dielectric materials

### Performance Optimizations
- Resource caching for shaders, textures, and materials
- Efficient component system with minimal overhead
- Optimized rendering pipeline with minimal state changes

## Future Enhancements

- [ ] Shadow Mapping
- [ ] Post-processing effects
- [ ] Animation system
- [ ] Physics integration
- [ ] Audio system
- [ ] Particle systems

## Credits

Based on the [tutorial by Rick Twohy](https://github.com/twohyjr/Metal-Game-Engine-Tutorial)

## License

This project is open source and available for educational purposes.
