import MetalKit

class SamusArmyScene : Scene {
    
    private var _samusModels: [GameObject] = []
    
    override func buildScene() {
        
        // Camera - positioned to view the army
        let camera = DebugCameraGameObject()
        camera.position = float3(0, 5, 15)  // Higher and further back
        addChild(camera)
        
        // Overhead lights - bright environment lighting from above
        let overheadLight1 = LightGameObject(
            position: float3(0, 15, 0),  // Directly above center
            color: Colors.White,
            intensity: 30,
            ambient: 0.6,  // High ambient for environment lighting
            range: 100  // Very large range to cover everything
        )
        addChild(overheadLight1)
        
        let overheadLight2 = LightGameObject(
            position: float3(10, 12, 10),
            color: Colors.White,
            intensity: 25,
            ambient: 0.5,
            range: 80
        )
        addChild(overheadLight2)
        
        let overheadLight3 = LightGameObject(
            position: float3(-10, 12, 10),
            color: Colors.White,
            intensity: 25,
            ambient: 0.5,
            range: 80
        )
        addChild(overheadLight3)
        
        // Side lights for fill - increased ranges to cover entire grid
        let mainLight = LightGameObject(
            position: float3(15, 8, 0),
            color: Colors.White,
            intensity: 25,
            ambient: 0.4,
            range: 100  // Increased to cover entire grid
        )
        addChild(mainLight)
        
        let accentLight = LightGameObject(
            position: float3(-15, 8, 0),
            color: float4(0.9, 0.95, 1.0, 1.0),
            intensity: 25,
            ambient: 0.4,
            range: 100  // Increased to cover entire grid
        )
        addChild(accentLight)
        
        // Front and back lights - increased ranges
        let frontLight = LightGameObject(
            position: float3(0, 8, 15),
            color: Colors.White,
            intensity: 22,
            ambient: 0.35,
            range: 100  // Increased to cover entire grid
        )
        addChild(frontLight)
        
        let backLight = LightGameObject(
            position: float3(0, 8, -15),
            color: Colors.White,
            intensity: 22,
            ambient: 0.35,
            range: 100  // Increased to cover entire grid
        )
        addChild(backLight)
        
        // Corner lights for even coverage
        let cornerLight1 = LightGameObject(
            position: float3(12, 6, 12),
            color: Colors.White,
            intensity: 18,
            ambient: 0.3,
            range: 80
        )
        addChild(cornerLight1)
        
        let cornerLight2 = LightGameObject(
            position: float3(-12, 6, 12),
            color: Colors.White,
            intensity: 18,
            ambient: 0.3,
            range: 80
        )
        addChild(cornerLight2)
        
        let cornerLight3 = LightGameObject(
            position: float3(12, 6, -12),
            color: Colors.White,
            intensity: 18,
            ambient: 0.3,
            range: 80
        )
        addChild(cornerLight3)
        
        let cornerLight4 = LightGameObject(
            position: float3(-12, 6, -12),
            color: Colors.White,
            intensity: 18,
            ambient: 0.3,
            range: 80
        )
        addChild(cornerLight4)
        
        // Samus army setup
        let textureRef = TextureReference("samus", fileExtension: "png", textureLoaderOrigin: MTKTextureLoader.Origin.bottomLeft)
        let meshRef = ModelMeshReference("samus")
        
        // Create 100 Samus models in a 10x10 grid
        let gridSize = 10
        let spacing: Float = 2.0  // Space between models
        let startX: Float = Float(-gridSize / 2) * spacing + spacing / 2
        let startZ: Float = Float(-gridSize / 2) * spacing + spacing / 2
        
        for row in 0..<gridSize {
            for col in 0..<gridSize {
                let index = row * gridSize + col
                
                // Make all characters plastic for brighter appearance
                // Plastic materials have full diffuse scattering, making them brighter
                let material: PBRTextureMaterial
                let roughness = Float((row + col) % 10) / 10.0 * 0.5 + 0.2  // 0.2 to 0.7 (vary roughness for visual interest)
                material = PBRTextureMaterial.plastic(textureRef, roughness: roughness)
                
                // Alternative: If you want them even brighter, you can reduce metallic further:
                // material.setMetallic(0.0)  // Already 0.0 for plastic, but you could go lower if needed
                
                let samus = PBRSampledModelGameObject(
                    modelMeshReference: meshRef,
                    textureReference: textureRef,
                    material: material
                )
                
                // Position in grid - on the floor
                samus.position = float3(
                    startX + Float(col) * spacing,
                    0,  // On the floor (y=0)
                    startZ + Float(row) * spacing
                )
                
                // Add slight rotation variation
                samus.rotation.y = Float(index) * 0.1
                
                // Add rotation component to make them spin
                samus.addComponent(RotateYComponent())
                
                // Store reference for scaling
                _samusModels.append(samus)
                
                addChild(samus)
            }
        }
        
        // Add component to control character scaling in real-time
        let scaleController = GameObject()
        let scaleComponent = CharacterScaleComponent()
        scaleComponent.setCharacters(_samusModels)
        scaleController.addComponent(scaleComponent)
        addChild(scaleController)
        
        // Ground plane - green grass
        let groundMaterial = PBRMaterial.brightGrass()  // Bright green grass for a natural look
        let groundQuad = GameObject()
        groundQuad.position = float3(0, -0.5, 0)  // Slightly below models (y=0)
        groundQuad.rotation.x = -Float.pi / 2  // Rotate -90 degrees around X to make it horizontal (face up)
        groundQuad.scale = float3(Float(gridSize) * spacing * 1.5, 1, Float(gridSize) * spacing * 1.5)  // Larger than grid for better visibility
        groundQuad.addComponent(MeshRenderer(meshReference: BuiltInMeshReference(.Quad), material: groundMaterial))
        addChild(groundQuad)
    }
}

