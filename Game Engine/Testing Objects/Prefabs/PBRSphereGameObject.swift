import MetalKit

class PBRSphereGameObject : GameObject {
    
    private var _material: PBRMaterial!
    
    init(material: PBRMaterial) {
        super.init()
        _material = material
        self.addComponent(MeshRenderer(meshReference: ModelMeshReference("sphere"), material: material))
    }
    
    convenience init(materialType: String) {
        let material: PBRMaterial
        switch materialType.lowercased() {
        case "gold":
            material = PBRMaterial.gold()
        case "copper":
            material = PBRMaterial.copper()
        case "chrome":
            material = PBRMaterial.chrome()
        case "redplastic":
            material = PBRMaterial.plastic(float3(0.8, 0.1, 0.1))
        case "blueplastic":
            material = PBRMaterial.plastic(float3(0.1, 0.2, 0.8))
        case "greenplastic":
            material = PBRMaterial.plastic(float3(0.1, 0.8, 0.2))
        default:
            material = PBRMaterial.gold()
        }
        self.init(material: material)
    }
}

