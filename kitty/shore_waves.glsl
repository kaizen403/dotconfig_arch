#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

// Wave function - trochoidal-like for more realistic wave shape
float wave(vec2 pos, float time, float wavelength, float amplitude, float speed, float direction) {
    float k = 6.28318 / wavelength;
    float phase = k * (pos.x * cos(direction) + pos.y * sin(direction)) - speed * time;
    
    // Trochoidal wave shape (more realistic than sine)
    float steepness = 0.6;
    float q = steepness / (k * amplitude);
    
    float x = q * amplitude * cos(phase);
    float y = amplitude * sin(phase);
    
    return y;
}

// Foam pattern for wave crests
float foam(vec2 uv, float waveHeight, float time) {
    float foamNoise = fract(sin(dot(uv * 50.0 + time * 0.5, vec2(12.9898, 78.233))) * 43758.5453);
    float foamMask = smoothstep(0.5, 0.9, waveHeight);
    return foamNoise * foamMask;
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        vec2 uv = v_uv;
        
        // Create multiple wave layers
        float wave1 = wave(uv * 5.0, u_time * 0.8, 3.0, 0.15, 2.0, 0.0);
        float wave2 = wave(uv * 8.0 + vec2(0.5), u_time * 0.6, 2.0, 0.08, 1.5, 0.2);
        float wave3 = wave(uv * 12.0 + vec2(1.0), u_time * 0.9, 1.5, 0.05, 2.5, -0.1);
        
        // Combine waves
        float totalWave = wave1 + wave2 * 0.5 + wave3 * 0.25;
        
        // Calculate wave slope for lighting
        float slope = wave1 - wave2;
        
        // Base ocean colors - darker navy
        vec3 deepWater = vec3(0.01, 0.03, 0.08);
        vec3 midWater = vec3(0.03, 0.07, 0.15);
        vec3 shallowWater = vec3(0.05, 0.12, 0.22);
        
        // Color based on wave height (deeper = darker)
        float heightNorm = (totalWave + 0.3) / 0.6;
        vec3 waterColor = mix(deepWater, midWater, smoothstep(0.0, 0.5, heightNorm));
        waterColor = mix(waterColor, shallowWater, smoothstep(0.5, 1.0, heightNorm));
        
        // Add specular highlights on wave crests facing light - reduced
        float specular = pow(max(0.0, slope + 0.3), 3.0) * 0.2;
        vec3 highlight = vec3(0.2, 0.35, 0.5) * specular;
        
        // Foam on crests - reduced
        float foamAmount = foam(uv, heightNorm, u_time);
        vec3 foamColor = vec3(0.7, 0.75, 0.8) * foamAmount * 0.3;
        
        // Combine everything
        vec3 finalColor = waterColor + highlight + foamColor;
        
        // Add some subtle caustic-like light patterns - reduced
        float caustics = sin(uv.x * 20.0 + u_time) * sin(uv.y * 20.0 + u_time * 0.7) * 0.5 + 0.5;
        caustics = pow(caustics, 4.0) * 0.08;
        finalColor += vec3(0.08, 0.18, 0.28) * caustics;
        
        o_color = vec4(max(texColor.rgb, finalColor), texColor.a);
    } else {
        o_color = texColor;
    }
}
