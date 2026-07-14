#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

// A mathematical approach to fluid dynamics without needing a physics buffer.
// It creates a lava-lamp / plasma / liquid mercury style effect.

mat2 rot(float a) {
    float c = cos(a), s = sin(a);
    return mat2(c, -s, s, c);
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    // Apply only to background areas (works in nvim/opencode)
    if (lum < 0.45) {
        // Normalize coordinates and adjust for aspect ratio
        vec2 p = v_uv * 2.0 - 1.0;
        p.x *= u_resolution.x / u_resolution.y;
        
        float time = u_time * 0.4;
        
        // Fluid math: warp coordinates repeatedly
        vec2 uv = p;
        for(float i = 1.0; i < 5.0; i++) {
            // Rotate and scale the space
            uv *= rot(time * 0.1 * i);
            
            // Non-linear fluid distortion
            uv.x += 0.3 / i * sin(i * uv.y + time);
            uv.y += 0.3 / i * cos(i * uv.x + time);
        }
        
        // Use the heavily warped coordinates to calculate a fluid density
        float fluid = length(sin(uv * 1.5));
        
        // Soften it into smooth blobs of liquid
        fluid = smoothstep(0.4, 1.2, fluid);
        
        // --- Fluid Colors ---
        // You can change these! Currently set to deep cyber/plasma colors.
        vec3 colorA = vec3(0.05, 0.01, 0.12); // Deep purple
        vec3 colorB = vec3(0.01, 0.15, 0.18); // Teal/Cyan blob edges
        
        // Mix the colors based on the fluid density
        vec3 liquidColor = mix(colorA, colorB, fluid);
        
        // Highlight the peaks of the fluid blobs
        liquidColor += vec3(0.1, 0.3, 0.4) * pow(fluid, 3.0) * 0.4;
        
        // Blend it smoothly onto the existing terminal background
        o_color = vec4(mix(texColor.rgb, liquidColor, 0.6), texColor.a);
    } else {
        // Text remains crisp
        o_color = texColor;
    }
}
