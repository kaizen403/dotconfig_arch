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

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        vec2 uv = (v_uv - 0.5) * 2.0;
        uv.x *= u_resolution.x / u_resolution.y;
        
        vec2 p = uv * 2.0;
        float t = u_time * 0.3;
        
        // Pure trigonometry, zero noise/randomness.
        // By stacking slightly offset sine waves, we get predictable, elegant curves.
        float pattern = 0.0;
        
        // We evaluate 4 specific layers of curves
        for(float i = 1.0; i <= 4.0; i++) {
            // Rotate the space slightly for each layer
            p *= rot(0.5);
            
            // Add a sine wave based on position and time
            float wave = sin(p.x * 2.0 * i + p.y + t * i);
            
            // Convert to a ridge and add to the pattern
            pattern += (1.0 - abs(wave)) / i;
        }
        
        // Normalize the pattern
        pattern *= 0.3;
        
        // Sharpen it
        pattern = pow(pattern, 2.5);
        
        // Colors
        vec3 darkBlue = vec3(0.005, 0.01, 0.03); 
        vec3 midBlue = vec3(0.02, 0.07, 0.15);   
        vec3 lightCyan = vec3(0.15, 0.35, 0.55); 
        
        // Base shadow gradient
        vec3 color = mix(darkBlue, midBlue, smoothstep(0.0, 0.3, pattern));
        // Bright highlights
        color = mix(color, lightCyan, smoothstep(0.4, 1.0, pattern) * 0.8);
        
        o_color = vec4(max(texColor.rgb, color), texColor.a);
    } else {
        o_color = texColor;
    }
}
