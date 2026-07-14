#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

mat2 rot(float a) {
    float s = sin(a), c = cos(a);
    return mat2(c, -s, s, c);
}

// Simple noise
float noise(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453) * 2.0 - 1.0;
}

// Smooth noise for gentle water flow
float smoothNoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(
        mix(noise(i + vec2(0.0, 0.0)), noise(i + vec2(1.0, 0.0)), f.x),
        mix(noise(i + vec2(0.0, 1.0)), noise(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        vec2 uv = (v_uv - 0.5) * 2.0;
        uv.x *= u_resolution.x / u_resolution.y;
        
        vec2 p = uv * 3.0; 
        float t = u_time * 0.2;
        
        // Tilt diagonally to match the reference image's general direction
        p *= rot(-0.5); 
        
        // --- WATER-LIKE RANDOMNESS ---
        // Just enough smooth noise to make it feel like slowly drifting water.
        // It's not chaotic, just gently uneven.
        p.x += smoothNoise(p * 1.0 + t) * 0.5;
        p.y += smoothNoise(p * 1.0 - t * 0.8) * 0.5;
        
        // Sine-wave warping for continuous fluid curves
        for(float i = 1.0; i < 4.0; i++) {
            p *= rot(0.2); 
            p.x += 0.6 / i * sin(i * p.y * 1.1 + t * 1.2) + 0.1;
            p.y += 0.6 / i * cos(i * p.x * 0.9 + t * 1.0) - 0.1;
        }
        
        float wave = sin(p.x * 2.0 + p.y * 1.5);
        
        float ridge = 1.0 - abs(wave);
        float highlight = pow(ridge, 6.0); // Slightly softer than 7.0, so the light spreads a bit more like water
        float shadow = wave * 0.5 + 0.5;

        // --- DARK Colors ---
        vec3 darkBlue = vec3(0.005, 0.01, 0.03); 
        vec3 midBlue = vec3(0.02, 0.07, 0.15);   
        vec3 lightCyan = vec3(0.15, 0.35, 0.55); 
        
        vec3 color = mix(darkBlue, midBlue, smoothstep(0.3, 0.9, shadow));
        color = mix(color, lightCyan, highlight * 0.6);
        
        o_color = vec4(max(texColor.rgb, color * 0.5), texColor.a);
    } else {
        o_color = texColor;
    }
}
