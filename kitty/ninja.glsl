#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

float rand(vec2 co) {
    return fract(sin(dot(co.xy ,vec2(12.9898,78.233))) * 43758.5453);
}

void main() {
    // Original terminal frame
    vec4 texColor = texture(u_input, v_uv);
    
    // Calculate luminance to determine if it's background
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    // Only apply effect on dark backgrounds
    if (lum < 0.1) {
        // Simple matrix-style falling effect
        vec2 grid = v_uv * vec2(u_resolution.x / 10.0, u_resolution.y / 20.0);
        vec2 id = floor(grid);
        vec2 f = fract(grid);
        
        float col = rand(id);
        
        // Falling animation
        float drop = fract(col * 10.0 + u_time * 0.5);
        float intensity = smoothstep(0.0, 0.5, drop - v_uv.y) * smoothstep(1.0, 0.5, drop - v_uv.y);
        
        // Subtle blue-ish/purple "ninja" color
        vec3 bgEffect = vec3(0.2, 0.1, 0.4) * intensity * 0.4;
        
        // Add a slight moving scanline
        float scanline = sin(v_uv.y * u_resolution.y * 0.5 - u_time * 5.0) * 0.02;
        
        o_color = vec4(texColor.rgb + bgEffect + scanline, texColor.a);
    } else {
        // Give text a tiny glowing aura (chromatic aberration)
        float offset = 0.001;
        float r = texture(u_input, v_uv + vec2(offset, 0.0)).r;
        float b = texture(u_input, v_uv - vec2(offset, 0.0)).b;
        o_color = vec4(r, texColor.g, b, texColor.a);
    }
}
