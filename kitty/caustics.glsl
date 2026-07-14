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
        vec2 uv = v_uv * 2.0 - 1.0;
        uv.x *= u_resolution.x / u_resolution.y;
        
        // 1. FASTER, MORE CHAOTIC FLOW
        float time = u_time * 0.7; // Speed it up
        vec2 p = uv * 3.5 + vec2(time * 0.4, time * 0.6); // Scale up for more waves
        
        // 2. INCREASED ITERATIONS for more chaos/turbulence
        for (float i = 1.0; i < 7.0; i++) { // Went from 4.0 to 7.0
            vec2 newp = p;
            newp.x += 0.8 / i * sin(i * p.y + time + 0.3) + 0.5; // Increased displacement
            newp.y += 0.8 / i * cos(i * p.x + time + 0.3) - 0.5;
            p = newp;
        }
        
        float intensity = 0.5 * sin(3.0 * p.x) + 0.5 * sin(3.0 * p.y);
        
        float waveBody = smoothstep(0.3, 0.9, intensity); // Tighter step for sharper peaks
        float waveCrest = smoothstep(0.7, 1.0, intensity);
        
        // 3. DARKER WATER: Much deeper, darker tint on the background
        vec3 tintedBg = mix(texColor.rgb, vec3(0.005, 0.015, 0.04), 0.7); // Very dark navy/black
        
        // 4. DIMMER WAVE BODY, SHARP CRESTS
        vec3 waveColor = vec3(0.02, 0.1, 0.25) * waveBody * 0.4; // Darker blue body
        vec3 highlightColor = vec3(0.1, 0.4, 0.7) * waveCrest * 0.5; // Slightly dimmer highlights
        
        vec3 finalColor = tintedBg + waveColor + highlightColor;
        
        o_color = vec4(finalColor, texColor.a);
    } else {
        o_color = texColor;
    }
}
