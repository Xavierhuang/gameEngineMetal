import MetalKit

/// Component that allows real-time scaling of characters using keyboard input and mouse selection
/// Left-click to select/deselect characters
/// Press '=' or '+' to increase size, '-' to decrease size (only affects selected characters)
/// Press 'A' to select all, 'D' to deselect all
class CharacterScaleComponent : Component, Updatable {
    
    private var _characters: [GameObject] = []
    private var _selectedCharacters: Set<GameObject> = []
    private var _characterScales: [GameObject: Float] = [:]  // Individual scales for each character
    private var _scaleSpeed: Float = 2.0  // Scale change per second
    private var _selectionRadius: Float = 0.8  // Bounding sphere radius for selection (reduced for accuracy)
    private var _wasMousePressed: Bool = false  // Track mouse button state
    
    public func setCharacters(_ characters: [GameObject]) {
        _characters = characters
        // Initialize all characters to scale 1.0
        for character in _characters {
            character.scale = float3(repeating: 1.0)
            _characterScales[character] = 1.0
        }
    }
    
    
    func doUpdate() {
        // Handle mouse click for selection
        let isMousePressed = Mouse.isMouseButtonPressed(button: MouseCodes.left)
        if isMousePressed && !_wasMousePressed {
            // Mouse was just pressed - perform selection
            handleMouseClick()
        }
        _wasMousePressed = isMousePressed
        
        // Handle keyboard input for scaling
        var scaleChange: Float = 0.0
        
        // Check for increase scale keys (=, +, or up arrow)
        if Keyboard.isKeyPressed(KeyCodes.equal) || 
           Keyboard.isKeyPressed(KeyCodes.keypadPlus) ||
           Keyboard.isKeyPressed(KeyCodes.upArrow) {
            scaleChange = _scaleSpeed * Time.deltaTime
        }
        
        // Check for decrease scale keys (- or down arrow)
        if Keyboard.isKeyPressed(KeyCodes.minus) || 
           Keyboard.isKeyPressed(KeyCodes.keypadMinus) ||
           Keyboard.isKeyPressed(KeyCodes.downArrow) {
            scaleChange = -_scaleSpeed * Time.deltaTime
        }
        
        // Select all
        if Keyboard.isKeyPressed(KeyCodes.a) {
            _selectedCharacters = Set(_characters)
        }
        
        // Deselect all
        if Keyboard.isKeyPressed(KeyCodes.d) {
            _selectedCharacters.removeAll()
        }
        
        // Update scale if there's a change and we have selected characters
        if scaleChange != 0.0 && !_selectedCharacters.isEmpty {
            for character in _selectedCharacters {
                if var currentScale = _characterScales[character] {
                    currentScale += scaleChange
                    currentScale = max(0.1, min(5.0, currentScale))  // Clamp between 0.1 and 5.0
                    _characterScales[character] = currentScale
                }
            }
        }
        
        // Update visual feedback for all characters (pulsing effect for selected)
        updateSelectionVisuals()
    }
    
    private func updateSelectionVisuals() {
        // Visual feedback: Selected characters will have a slight pulsing scale effect
        // This makes them stand out from unselected characters
        let pulseAmount: Float = 0.08
        let pulseSpeed: Float = 4.0
        let pulse = sin(Time.time * pulseSpeed) * pulseAmount
        
        for character in _characters {
            let baseScale = _characterScales[character] ?? 1.0
            
            if _selectedCharacters.contains(character) {
                // Add a slight pulse to selected characters
                character.scale = float3(repeating: baseScale + pulse)
            } else {
                // Unselected characters use their base scale
                character.scale = float3(repeating: baseScale)
            }
        }
    }
    
    private func handleMouseClick() {
        guard let camera = CameraManager.mainCamera else { return }
        
        // Get mouse position in viewport coordinates [-1, 1]
        let mouseViewport = Mouse.getMouseViewportPosition()
        
        // DEBUG: Print camera and mouse info
        print("\n=== CLICK DEBUG ===")
        print("Mouse Screen Position: (\(mouseViewport.x), \(mouseViewport.y))")
        print("Camera Position: (\(camera.gameObject.position.x), \(camera.gameObject.position.y), \(camera.gameObject.position.z))")
        print("Camera Rotation: (\(camera.gameObject.rotation.x), \(camera.gameObject.rotation.y), \(camera.gameObject.rotation.z))")
        print("Camera FOV: \(camera.fieldOfView)")
        print("Aspect Ratio: \(GameViewRenderer.aspectRatio)")
        
        // Find the character closest to mouse in screen space
        var closestCharacter: GameObject? = nil
        var closestScreenDistance: Float = Float.greatestFiniteMagnitude
        let maxScreenDistance: Float = 0.2  // Maximum screen distance to consider (in viewport coordinates)
        
        for character in _characters {
            // Get character's scale (use current scale or base scale)
            let characterScale = _characterScales[character] ?? 1.0
            let effectiveRadius = _selectionRadius * characterScale
            
            // Project character position to screen space
            let worldPos = float4(character.position, 1.0)
            let viewPos = camera.viewMatrix * worldPos
            let clipPos = camera.projectionMatrix * viewPos
            
            // Convert to NDC (Normalized Device Coordinates) [-1, 1]
            let w = clipPos.w
            if w <= 0 {
                continue  // Behind or at camera plane, skip
            }
            
            let ndcX = clipPos.x / w
            let ndcY = clipPos.y / w
            let ndcZ = clipPos.z / w
            
            // Check if character is in front of camera and within view frustum
            if ndcZ < -1.0 || ndcZ > 1.0 {
                continue  // Outside near/far planes
            }
            if abs(ndcX) > 1.0 || abs(ndcY) > 1.0 {
                continue  // Outside view frustum
            }
            
            // Mouse viewport Y is already in correct coordinate system (flipped)
            // NDC Y needs to be flipped to match screen coordinates
            let characterScreenX = ndcX
            let characterScreenY = -ndcY  // Flip Y to match screen coordinates
            
            // Calculate screen-space distance from mouse to character center
            let dx = characterScreenX - mouseViewport.x
            let dy = characterScreenY - mouseViewport.y
            let screenDistance = sqrt(dx * dx + dy * dy)
            
            // Calculate screen-space radius calculation
            // The character's actual size in world space is roughly 1-2 units tall
            // We need to account for the character's height, not just a small selection radius
            let viewPos3 = float3(viewPos.x, viewPos.y, viewPos.z)
            let distanceFromCamera = length(viewPos3)
            
            // Project the character's radius to screen space
            // Screen size in NDC = (world size / distance) / tan(FOV/2)
            let tanHalfFOV = tan(camera.fieldOfView * Float.pi / 180.0 / 2.0)
            
            // Use a larger effective radius - characters are roughly 1.5-2 units tall
            // Account for the character's full height, not just a small selection sphere
            let characterHeight: Float = 2.5 * characterScale  // Approximate character height (increased for better selection)
            let baseScreenRadius = (characterHeight / max(distanceFromCamera, 0.1)) / tanHalfFOV
            
            // Multiply the screen radius to make selection more forgiving
            // This accounts for the fact that characters extend beyond their center point
            let screenRadiusMultiplier: Float = 2.5  // Make selection area 2.5x larger
            let screenRadius = baseScreenRadius * screenRadiusMultiplier
            
            // Base selection tolerance - make it more forgiving for far-away characters
            let baseTolerance: Float = 0.4  // Base tolerance in screen space (increased)
            let distanceBasedTolerance = baseTolerance * (1.0 + distanceFromCamera / 40.0)  // Scale up for far characters
            
            // Check if mouse is within the character's screen-space bounds
            // Use the larger of: scaled screen radius or distance-based tolerance
            let effectiveScreenRadius = max(screenRadius, distanceBasedTolerance)
            
            // DEBUG: Print character info (only for characters near the mouse)
            if screenDistance < 0.5 {  // Only print characters within reasonable distance
                print("Character at world(\(character.position.x), \(character.position.y), \(character.position.z))")
                print("  -> Screen NDC: (\(ndcX), \(ndcY)) -> Screen: (\(characterScreenX), \(characterScreenY))")
                print("  -> Distance from camera: \(distanceFromCamera)")
                print("  -> Screen distance from mouse: \(screenDistance)")
                print("  -> Screen radius (from height): \(screenRadius)")
                print("  -> Effective screen radius (with tolerance): \(effectiveScreenRadius)")
                print("  -> Character height: \(characterHeight)")
                print("  -> In bounds: \(screenDistance <= effectiveScreenRadius)")
            }
            
            if screenDistance <= effectiveScreenRadius {
                // Prefer characters that are:
                // 1. Closer in screen space (screenDistance)
                // 2. If screen distance is similar (within 0.05), prefer the one closer to camera (in front)
                let distanceThreshold: Float = 0.05
                let isMuchCloser = screenDistance < closestScreenDistance - distanceThreshold
                let isSlightlyCloser = screenDistance < closestScreenDistance + distanceThreshold
                
                if isMuchCloser {
                    // Definitely closer in screen space
                    closestScreenDistance = screenDistance
                    closestCharacter = character
                } else if isSlightlyCloser && closestCharacter != nil {
                    // Similar screen distance - prefer the one closer to camera (in front)
                    let currentDistance = length(float3(viewPos.x, viewPos.y, viewPos.z))
                    if let currentClosest = closestCharacter {
                        // Calculate distance for current closest character
                        let currentClosestWorldPos = float4(currentClosest.position, 1.0)
                        let currentClosestViewPos = camera.viewMatrix * currentClosestWorldPos
                        let currentClosestDistance = length(float3(currentClosestViewPos.x, currentClosestViewPos.y, currentClosestViewPos.z))
                        
                        // Prefer the one closer to camera (smaller distance = in front)
                        if currentDistance < currentClosestDistance {
                            closestScreenDistance = screenDistance
                            closestCharacter = character
                        }
                    }
                } else if closestCharacter == nil {
                    // First character found
                    closestScreenDistance = screenDistance
                    closestCharacter = character
                }
            }
        }
        
        // Toggle selection of the closest character
        if let character = closestCharacter {
            print("SELECTED: Character at world(\(character.position.x), \(character.position.y), \(character.position.z))")
            print("  -> Closest screen distance: \(closestScreenDistance)")
            if _selectedCharacters.contains(character) {
                _selectedCharacters.remove(character)
                print("  -> DESELECTED")
            } else {
                _selectedCharacters.insert(character)
                print("  -> SELECTED")
            }
        } else {
            print("NO CHARACTER SELECTED (clicked on empty space)")
        }
        print("=== END CLICK DEBUG ===\n")
    }
    
    private func createRayFromMouse(mouseViewport: float2, camera: Camera) -> (origin: float3, direction: float3) {
        // Convert viewport coordinates to NDC (Normalized Device Coordinates)
        let ndcX = mouseViewport.x
        let ndcY = -mouseViewport.y  // Flip Y axis
        
        // Create a ray in view space
        let tanHalfFOV = tan(camera.fieldOfView * Float.pi / 180.0 / 2.0)
        let aspectRatio = GameViewRenderer.aspectRatio
        
        let viewSpaceX = ndcX * tanHalfFOV * aspectRatio
        let viewSpaceY = ndcY * tanHalfFOV
        
        // Ray direction in view space (pointing forward)
        var rayDir = float3(viewSpaceX, viewSpaceY, -1.0)
        rayDir = normalize(rayDir)
        
        // Transform ray to world space
        let viewMatrix = camera.viewMatrix
        let invViewMatrix = viewMatrix.inverse
        
        // Transform direction
        let worldDir = invViewMatrix * float4(rayDir, 0.0)
        let worldDirection = normalize(float3(worldDir.x, worldDir.y, worldDir.z))
        
        // Ray origin is camera position
        let rayOrigin = camera.gameObject.position
        
        return (origin: rayOrigin, direction: worldDirection)
    }
    
    private func raySphereIntersection(ray: (origin: float3, direction: float3), center: float3, radius: Float) -> Float? {
        let oc = ray.origin - center
        let a = dot(ray.direction, ray.direction)
        let b = 2.0 * dot(oc, ray.direction)
        let c = dot(oc, oc) - radius * radius
        let discriminant = b * b - 4 * a * c
        
        if discriminant < 0 {
            return nil  // No intersection
        }
        
        let sqrtDiscriminant = sqrt(discriminant)
        let t1 = (-b - sqrtDiscriminant) / (2.0 * a)
        let t2 = (-b + sqrtDiscriminant) / (2.0 * a)
        
        // Return the closest positive intersection
        if t1 > 0 {
            return t1
        } else if t2 > 0 {
            return t2
        }
        
        return nil  // Intersection is behind the ray
    }
    
    public func getSelectedCount() -> Int {
        return _selectedCharacters.count
    }
    
    public func isSelected(_ character: GameObject) -> Bool {
        return _selectedCharacters.contains(character)
    }
}

