#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        // Normalize coordinates and center them
        vec2 uv = (v_uv - 0.5) * 2.0;
        uv.x *= u_resolution.x / u_resolution.y;
        
        float t = u_time * 0.2;
        
        // Convert to polar coordinates for a swirling vortex fluid effect
        float radius = length(uv);
        float angle = atan(uv.y, uv.x);
        
        // Add a twisting vortex effect
        angle += radius * 2.0 - t;
        
        // Convert back to cartesian for noise sampling
        vec2 p = vec2(cos(angle), sin(angle)) * radius;
        
        // Accumulate "glowing gas/liquid" layers
        vec3 col = vec3(0.0);
        
        for(float i = 1.0; i <= 3.0; i++) {
            // Distort the space
            p.x += 0.2 * sin(i * p.y * 3.0 + t);
            p.y += 0.2 * cos(i * p.x * 3.0 + t);
            
            // Draw smooth glowing blobs
            float glow = 0.05 / length(sin(p * 2.0 * i) + 0.1);
            
            // Add different colors for each layer
            if(i == 1.0) col += vec3(0.1, 0.02, 0.2) * glow; // Purple
            if(i == 2.0) col += vec3(0.01, 0.1, 0.15) * glow; // Cyan
            if(i == 3.0) col += vec3(0.0, 0.0, 0.1) * glow;   // Deep blue
        }
        
        // Dim the center slightly and darken the edges
        col *= smoothstep(0.0, 1.5, radius);
        col *= 1.0 - smoothstep(1.0, 2.5, radius);
        
        // Blend with the terminal background
        o_color = vec4(max(texColor.rgb, col * 0.8), texColor.a);
    } else {
        o_color = texColor;
    }
}
