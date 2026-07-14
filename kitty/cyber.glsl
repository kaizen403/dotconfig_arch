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
        vec2 p = v_uv * 2.0 - 1.0;
        
        if (p.y < 0.0) {
            float y = abs(p.y);
            vec2 uv = vec2(p.x / y, 1.0 / y);
            uv.y -= u_time * 2.0;
            
            vec2 fw = fwidth(uv);
            vec2 grid = smoothstep(1.0 - fw * 1.5, 1.0, fract(uv));
            float g = max(grid.x, grid.y);
            
            g *= smoothstep(0.0, 0.4, y);
            
            // PURE BLUE COLOR (no red)
            // r = 0.0, g = 0.4 (slight cyan), b = 1.0 (max blue)
            vec3 neonBlue = vec3(0.0, 0.4, 1.0) * g * 0.6;
            
            // Pure blue floor glow
            vec3 floorGlow = vec3(0.0, 0.05, 0.2) * (1.0 - y);
            
            o_color = vec4(max(texColor.rgb, neonBlue + floorGlow), texColor.a);
        } else {
            // Pure blue sky gradient
            vec3 sky = vec3(0.0, 0.01, 0.1) * (1.0 - p.y);
            o_color = vec4(max(texColor.rgb, sky), texColor.a);
        }
    } else {
        o_color = texColor;
    }
}
