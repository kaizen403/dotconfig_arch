#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

// Popular simple falling snow shader

float snow(vec2 uv, float scale) {
    float time = u_time * 0.5;
    
    // Add wind parallax 
    uv.x += time * 0.1;
    uv.y -= time * 0.5;
    
    uv *= scale;
    vec2 id = floor(uv);
    vec2 f = fract(uv);
    
    // Random position for snowflake inside the grid cell
    vec2 p = vec2(
        fract(sin(dot(id, vec2(12.9898, 78.233))) * 43758.5453),
        fract(sin(dot(id, vec2(39.346, 11.135))) * 43758.5453)
    );
    
    // Soft circle for the snowflake
    float d = length(f - p);
    return smoothstep(0.2, 0.05, d);
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        vec2 uv = v_uv;
        uv.x *= u_resolution.x / u_resolution.y;
        
        // Combine 3 layers of snow at different scales/depths
        float c = 0.0;
        c += snow(uv, 10.0) * 0.6; // Large, foreground
        c += snow(uv, 20.0) * 0.4; // Medium, midground
        c += snow(uv, 30.0) * 0.2; // Small, background
        
        vec3 snowColor = vec3(1.0, 1.0, 1.0) * c * 0.3; // Keep it subtle and transparent
        
        o_color = vec4(texColor.rgb + snowColor, texColor.a);
    } else {
        o_color = texColor;
    }
}
