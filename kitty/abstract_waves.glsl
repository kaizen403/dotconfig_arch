#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

// Clean, predictable trigonometric waves
void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        vec2 uv = v_uv;
        uv.x *= u_resolution.x / u_resolution.y;
        
        float time = u_time * 0.5;
        
        // Base coordinate scaling
        vec2 p = uv * 3.0;
        
        // Create 3 distinctly smooth, predictable sine waves moving in different directions
        // We use absolute values to create "ridges" 
        
        // Wave 1: Diagonal
        float w1 = sin((p.x + p.y) * 1.5 + time);
        w1 = 1.0 - abs(w1); // Creates the sharp ridge
        
        // Wave 2: Shallow angle
        float w2 = sin(p.x * 2.0 + p.y * 0.5 - time * 0.8);
        w2 = 1.0 - abs(w2);
        
        // Wave 3: Steep angle
        float w3 = sin(p.x * 0.5 - p.y * 2.0 + time * 1.2);
        w3 = 1.0 - abs(w3);
        
        // Combine the waves smoothly
        float combined = max(w1, max(w2, w3));
        
        // Sharpen the peaks
        combined = pow(combined, 3.0);
        
        // Background color (very dark blue)
        vec3 bg = vec3(0.01, 0.02, 0.04);
        // Highlight color (bright cyan/blue)
        vec3 hl = vec3(0.1, 0.3, 0.5);
        
        vec3 color = mix(bg, hl, combined * 0.6);
        
        o_color = vec4(max(texColor.rgb, color), texColor.a);
    } else {
        o_color = texColor;
    }
}
