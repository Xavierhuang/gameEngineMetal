# Why More Reflections Can Appear Darker

## The Physics Behind It

### Energy Conservation in PBR

In Physically Based Rendering, **energy is conserved**. This means:
- Light that is **reflected** (specular) is NOT **scattered** (diffuse)
- Light that is **scattered** (diffuse) is NOT **reflected** (specular)

### Metallic vs Non-Metallic Materials

**Metallic Materials (metallic = 1.0):**
```
kD = (1.0 - kS) * (1.0 - metallic)
   = (1.0 - kS) * (1.0 - 1.0)
   = (1.0 - kS) * 0.0
   = 0.0  ← NO DIFFUSE CONTRIBUTION!
```

- **No diffuse scattering** - light doesn't scatter in all directions
- **Only specular reflections** - light bounces off like a mirror
- If there's **nothing bright to reflect**, you see **darkness**

**Non-Metallic Materials (metallic = 0.0):**
```
kD = (1.0 - kS) * (1.0 - 0.0)
   = (1.0 - kS) * 1.0
   = (1.0 - kS)  ← FULL DIFFUSE CONTRIBUTION!
```

- **Full diffuse scattering** - light scatters in all directions
- **Also has reflections**, but less
- Appears **brighter overall** because diffuse scatters light everywhere

## Why Reflections Appear Dark

### Real-World Analogy

Think of a **mirror in a dark room**:
- The mirror reflects perfectly (100% reflection)
- But it reflects the **dark room** around it
- So the mirror appears **dark**

Now think of a **mirror reflecting a bright light**:
- Same mirror (100% reflection)
- But it reflects **bright light**
- So the mirror appears **bright**

### In Your Scene

Your scene has:
- **Black background** (nothing to reflect)
- **Point lights** (small bright dots)
- **No environment map** (no surrounding environment to reflect)

So:
- **Metallic Samus** reflects the **black background** → appears dark
- **Plastic Samus** scatters light in all directions → appears bright

## The Shader Code

Looking at the PBR shader:

```metal
// Energy conservation
float3 kS = F;  // How much is reflected (specular)
float3 kD = float3(1.0) - kS;  // How much is scattered (diffuse)
kD *= 1.0 - materialData.metallic;  // Metals have NO diffuse!

// For metallic materials:
// kD = 0, so only specular contributes
// Specular = reflections of the environment
// If environment is dark → reflections are dark → material appears dark
```

## Solutions to Make Metallic Materials Brighter

### Option 1: Increase Ambient Lighting (Current Approach)
- Add more ambient light specifically for metals
- Makes them visible but not physically accurate

### Option 2: Add Environment Maps / IBL (Image-Based Lighting)
- Provide something bright for metals to reflect
- More physically accurate
- Shows true reflective properties

### Option 3: Add More Direct Lights
- More point lights = more things to reflect
- Still limited compared to environment maps

## Summary

**More reflections appear darker when:**
1. There's **nothing bright to reflect** (dark environment)
2. The material has **no diffuse contribution** (metallic materials)
3. The scene lacks **environment lighting** (IBL)

**This is physically correct behavior!** In real life, a polished metal object in a dark room appears dark, while a matte painted object appears brighter because it scatters light.

