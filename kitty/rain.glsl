#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

// Helper to generate pseudo-random numbers
float hash(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.15) {
        // --- Heavy Rain on Glass Effect ---
        vec2 uv = v_uv;
        // Adjust for aspect ratio so drops aren't stretched
        uv.x *= u_resolution.x / u_resolution.y;
        
        float time = u_time * 1.5;
        
        // Tilt the rain diagonally
        vec2 rainUV = uv;
        rainUV.x += rainUV.y * 0.2; 
        
        // Create a grid for the raindrops
        vec2 grid = vec2(100.0, 5.0); // Dense horizontally, stretched vertically
        vec2 id = floor(rainUV * grid);
        vec2 f = fract(rainUV * grid);
        
        // Randomize the drop positions and speeds based on their grid ID
        float randomVal = hash(id);
        
        // Move the drops downwards over time
        float dropY = fract(rainUV.y * grid.y - time * (randomVal * 0.5 + 0.5));
        
        // Shape the raindrop (thick at bottom, thin at top)
        float dropShape = smoothstep(0.1, 0.5, f.x) * smoothstep(0.9, 0.5, f.x);
        dropShape *= smoothstep(0.0, 0.2, dropY) * smoothstep(1.0, 0.2, dropY);
        
        // Create the streak behind the drop
        float streak = smoothstep(0.4, 0.6, f.x) * smoothstep(0.6, 0.4, f.x);
        streak *= smoothstep(dropY, dropY + 0.5, 1.0) * 0.3; // Fade out upwards
        
        float rainIntensity = (dropShape + streak) * step(0.3, randomVal); // Only spawn drops on some columns
        
        // Base dark blue/grey background
        vec3 bgColor = vec3(0.02, 0.04, 0.08);
        
        // Raindrop color (refracting light)
        vec3 rainColor = vec3(0.6, 0.7, 0.9);
        
        vec3 finalBg = mix(bgColor, rainColor, rainIntensity * 0.4);
        
        o_color = vec4(max(texColor.rgb, finalBg), texColor.a);
    } else {
        o_color = texColor;
    }
}
