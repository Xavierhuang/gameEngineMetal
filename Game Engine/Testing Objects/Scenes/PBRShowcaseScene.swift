import MetalKit

class PBRShowcaseScene : Scene {
    
    override func buildScene() {
        
        // Camera - positioned to view the scene
        let camera = DebugCameraGameObject()
        camera.position = float3(0, 0, 5)  // Back away from scene
        addChild(camera)
        
        // Main directional light (sun-like)
        let mainLight = LightGameObject(
            position: float3(2, 3, 2),
            color: Colors.White,
            intensity: 8,
            ambient: 0.3,
            range: 15
        )
        addChild(mainLight)
        
        // Accent light (colored)
        let accentLight = LightGameObject(
            position: float3(-2, 2, -2),
            color: float4(0.8, 0.9, 1.0, 1.0),  // Cool blue-white
            intensity: 5,
            ambient: 0.2,
            range: 12
        )
        addChild(accentLight)
        
        // Row 1: Metallic materials (spheres)
        let goldSphere = PBRSphereGameObject(materialType: "gold")
        goldSphere.position = float3(-1.5, 1.5, 0)
        goldSphere.addComponent(RotateComponent())
        addChild(goldSphere)
        
        let copperSphere = PBRSphereGameObject(materialType: "copper")
        copperSphere.position = float3(0, 1.5, 0)
        copperSphere.addComponent(RotateComponent())
        addChild(copperSphere)
        
        let chromeSphere = PBRSphereGameObject(materialType: "chrome")
        chromeSphere.position = float3(1.5, 1.5, 0)
        chromeSphere.addComponent(RotateComponent())
        addChild(chromeSphere)
        
        // Row 2: Plastic materials (spheres)
        let redPlasticSphere = PBRSphereGameObject(materialType: "redplastic")
        redPlasticSphere.position = float3(-1.5, 0, 0)
        redPlasticSphere.addComponent(RotateComponent())
        addChild(redPlasticSphere)
        
        let bluePlasticSphere = PBRSphereGameObject(materialType: "blueplastic")
        bluePlasticSphere.position = float3(0, 0, 0)
        bluePlasticSphere.addComponent(RotateComponent())
        addChild(bluePlasticSphere)
        
        let greenPlasticSphere = PBRSphereGameObject(materialType: "greenplastic")
        greenPlasticSphere.position = float3(1.5, 0, 0)
        greenPlasticSphere.addComponent(RotateComponent())
        addChild(greenPlasticSphere)
        
        // Row 3: More material examples (spheres)
        let woodSphere = PBRSphereGameObject(material: PBRMaterial.wood())
        woodSphere.position = float3(-1.5, -1.5, 0)
        woodSphere.addComponent(RotateComponent())
        addChild(woodSphere)
        
        let concreteSphere = PBRSphereGameObject(material: PBRMaterial.concrete())
        concreteSphere.position = float3(0, -1.5, 0)
        concreteSphere.addComponent(RotateComponent())
        addChild(concreteSphere)
        
        let rubberSphere = PBRSphereGameObject(material: PBRMaterial.rubber(float3(0.2, 0.2, 0.2)))
        rubberSphere.position = float3(1.5, -1.5, 0)
        rubberSphere.addComponent(RotateComponent())
        addChild(rubberSphere)
        
        // Ground plane (large quad with concrete material)
        let groundMaterial = PBRMaterial.concrete()
        let groundQuad = GameObject()
        groundQuad.position = float3(0, -2.5, 0)
        groundQuad.scale = float3(5, 1, 5)
        groundQuad.addComponent(MeshRenderer(meshReference: BuiltInMeshReference(.Quad), material: groundMaterial))
        addChild(groundQuad)
    }
}

