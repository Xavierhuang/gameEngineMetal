import MetalKit

class SamusPBRScene : Scene {
    
    override func buildScene() {
        
        // Camera - positioned to view Samus
        let camera = DebugCameraGameObject()
        camera.position = float3(0, 0, 3)
        addChild(camera)
        
        // Main light - positioned to light all three evenly from the right-front
        let mainLight = LightGameObject(
            position: float3(4, 3, 2),  // Right-front position
            color: Colors.White,
            intensity: 15,  // Increased intensity
            ambient: 0.4,   // Increased ambient
            range: 35  // Larger range to cover all three
        )
        addChild(mainLight)
        
        // Accent light - positioned to light all three evenly from the left-front
        let accentLight = LightGameObject(
            position: float3(-4, 3, 2),  // Left-front position
            color: float4(0.8, 0.9, 1.0, 1.0),
            intensity: 12,  // Increased intensity
            ambient: 0.3,   // Increased ambient
            range: 35  // Larger range to cover all three
        )
        addChild(accentLight)
        
        // Additional fill light from behind - positioned to light all three evenly
        let fillLight = LightGameObject(
            position: float3(0, 3, -3),  // Behind all three, centered
            color: Colors.White,
            intensity: 10,  // Increased intensity
            ambient: 0.25,  // Increased ambient
            range: 30  // Larger range to cover all three
        )
        addChild(fillLight)
        
        // Extra light specifically for the left (metallic) Samus
        let leftLight = LightGameObject(
            position: float3(-2, 2, 1),  // Close to left Samus
            color: Colors.White,
            intensity: 8,
            ambient: 0.2,
            range: 10
        )
        addChild(leftLight)
        
        // Samus with different PBR material presets
        let textureRef = TextureReference("samus", fileExtension: "png", textureLoaderOrigin: MTKTextureLoader.Origin.bottomLeft)
        let meshRef = ModelMeshReference("samus")
        
        // Metallic Samus (shiny armor) - smoother for more reflection
        let metallicMaterial = PBRTextureMaterial.metallic(textureRef, roughness: 0.1)  // Very smooth for strong reflections
        let metallicSamus = PBRSampledModelGameObject(
            modelMeshReference: meshRef,
            textureReference: textureRef,
            material: metallicMaterial
        )
        metallicSamus.position = float3(-1.5, 0, 0)
        addChild(metallicSamus)
        
        // Plastic/Painted Samus (matte finish) - rougher to reduce reflections
        let plasticMaterial = PBRTextureMaterial.plastic(textureRef, roughness: 0.6)  // Rougher to show it's not reflective
        let plasticSamus = PBRSampledModelGameObject(
            modelMeshReference: meshRef,
            textureReference: textureRef,
            material: plasticMaterial
        )
        plasticSamus.position = float3(0, 0, 0)
        addChild(plasticSamus)
        
        // Custom PBR Samus (balanced) - medium settings
        let customMaterial = PBRTextureMaterial(textureRef)
        customMaterial.setAlbedo(float3(1, 1, 1))
        customMaterial.setMetallic(0.5)  // Semi-metallic
        customMaterial.setRoughness(0.4)  // Medium roughness
        
        let customSamus = PBRSampledModelGameObject(
            modelMeshReference: meshRef,
            textureReference: textureRef,
            material: customMaterial
        )
        customSamus.position = float3(1.5, 0, 0)
        addChild(customSamus)
        
        // Ground plane
        let groundMaterial = PBRMaterial.concrete()
        let groundQuad = GameObject()
        groundQuad.position = float3(0, -1.5, 0)
        groundQuad.scale = float3(6, 1, 6)
        groundQuad.addComponent(MeshRenderer(meshReference: BuiltInMeshReference(.Quad), material: groundMaterial))
        addChild(groundQuad)
    }
}

