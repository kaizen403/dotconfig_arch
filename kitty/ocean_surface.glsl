#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

// Better noise for organic water
vec2 hash22(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xx + p3.yz) * p3.zy);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    
    float a = dot(hash22(i), f);
    float b = dot(hash22(i + vec2(1.0, 0.0)), f - vec2(1.0, 0.0));
    float c = dot(hash22(i + vec2(0.0, 1.0)), f - vec2(0.0, 1.0));
    float d = dot(hash22(i + vec2(1.0, 1.0)), f - vec2(1.0, 1.0));
    
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

// Fractal Brownian Motion for water detail
float fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;
    float frequency = 1.0;
    
    for (int i = 0; i < 5; i++) {
        value += amplitude * noise(p * frequency);
        amplitude *= 0.5;
        frequency *= 2.0;
    }
    return value;
}

// Wave displacement for normal calculation
vec2 waveDisplace(vec2 uv, float time) {
    vec2 displacement = vec2(0.0);
    
    // Large rolling waves
    displacement.x += sin(uv.y * 3.0 + time * 0.7) * 0.08;
    displacement.y += cos(uv.x * 2.5 + time * 0.6) * 0.06;
    
    // Medium detail waves
    displacement.x += sin(uv.y * 7.0 - time * 1.1) * 0.04;
    displacement.y += sin(uv.x * 6.0 + time * 0.9) * 0.03;
    
    // Small chop
    vec2 fbmCoord = uv * 12.0 + time * 0.5;
    displacement += (vec2(noise(fbmCoord), noise(fbmCoord + 100.0)) - 0.5) * 0.05;
    
    return displacement;
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        vec2 uv = v_uv;
        
        // Get displaced coordinates for wave effect
        vec2 displaced = uv + waveDisplace(uv, u_time);
        
        // Calculate surface normal from displacement
        vec2 delta = vec2(0.01, 0.0);
        vec2 dispRight = waveDisplace(uv + delta, u_time);
        vec2 dispUp = waveDisplace(uv + delta.yx, u_time);
        
        vec3 normal = normalize(vec3(
            (dispRight.x - displaced.x) * 20.0,
            (dispUp.y - displaced.y) * 20.0,
            1.0
        ));
        
        // Light direction (sun from upper right)
        vec3 lightDir = normalize(vec3(0.4, -0.3, 1.0));
        
        // View direction
        vec3 viewDir = normalize(vec3(0.0, 0.0, 1.0));
        
        // Fresnel effect (more reflective at glancing angles)
        float fresnel = pow(1.0 - max(dot(normal, viewDir), 0.0), 3.0);
        
        // Specular reflection (sun sparkles)
        vec3 halfDir = normalize(lightDir + viewDir);
        float specAngle = max(dot(normal, halfDir), 0.0);
        float specular = pow(specAngle, 128.0) * 0.8;
        
        // Add sparkles on wave crests
        float sparkleNoise = fbm(uv * 25.0 + time * 2.0);
        float sparkle = pow(sparkleNoise, 8.0) * fresnel * 0.6;
        
        // Water color depth gradient
        vec3 deepOcean = vec3(0.0, 0.03, 0.08);
        vec3 midOcean = vec3(0.01, 0.08, 0.15);
        vec3 shallowOcean = vec3(0.03, 0.15, 0.25);
        vec3 foamColor = vec3(0.7, 0.75, 0.8);
        
        // Height-based coloring
        float waveHeight = displaced.y - uv.y;
        float heightNorm = smoothstep(-0.15, 0.15, waveHeight);
        
        vec3 waterColor = mix(deepOcean, midOcean, heightNorm * 0.7);
        waterColor = mix(waterColor, shallowOcean, pow(heightNorm, 2.0) * 0.5);
        
        // Subsurface scattering (glow from within on wave backs)
        float subsurface = pow(max(0.0, -waveHeight), 2.0) * 0.4;
        vec3 subsurfaceColor = vec3(0.05, 0.2, 0.35) * subsurface;
        
        // Foam on crests (only where waves are breaking)
        float foam = smoothstep(0.08, 0.15, waveHeight) * noise(uv * 20.0 + time);
        foam *= noise(uv * 40.0 - time * 0.5);
        waterColor = mix(waterColor, foamColor, foam * 0.5);
        
        // Combine lighting
        vec3 finalColor = waterColor;
        finalColor += subsurfaceColor;
        finalColor += vec3(0.9, 0.95, 1.0) * specular;
        finalColor += vec3(0.6, 0.75, 0.9) * sparkle;
        
        // Atmospheric haze toward horizon
        float depth = 1.0 - uv.y;
        finalColor = mix(finalColor, vec3(0.02, 0.06, 0.12), depth * 0.3);
        
        o_color = vec4(max(texColor.rgb, finalColor), texColor.a);
    } else {
        o_color = texColor;
    }
}
