import MetalKit

class PBRSampledModelGameObject : GameObject {
    
    init(
        modelMeshReference: ModelMeshReference,
        textureReference: TextureReference,
        material: PBRTextureMaterial? = nil
    ) {
        super.init()
        
        // Use provided material or create a default one
        let pbrMaterial = material ?? PBRTextureMaterial.painted(textureReference)
        
        self.addComponent(MeshRenderer(meshReference: modelMeshReference, material: pbrMaterial))
        self.addComponent(RotateYComponent())
    }
}

