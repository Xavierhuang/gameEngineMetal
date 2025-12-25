import MetalKit

class PBRCubeGameObject : GameObject {
    
    init(material: PBRMaterial) {
        super.init()
        self.addComponent(MeshRenderer(meshReference: BuiltInMeshReference(.Cube), material: material))
    }
}

