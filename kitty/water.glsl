#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;
// Return to the FBM noise but smoothed out
vec2 hash( vec2 p ) {
    p = vec2( dot(p,vec2(127.1,311.7)), dot(p,vec2(269.5,183.3)) );
    return -1.0 + 2.0*fract(sin(p)*43758.5453123);
}
float noise( in vec2 p ) {
    const float K1 = 0.366025404; // (sqrt(3)-1)/2;
    const float K2 = 0.211324865; // (3-sqrt(3))/6;
    vec2  i = floor( p + (p.x+p.y)*K1 );
    vec2  a = p - i + (i.x+i.y)*K2;
    float m = step( a.y, a.x ); 
    vec2  o = vec2( m, 1.0 - m );
    vec2  b = a - o + K2;
    vec2  c = a - 1.0 + 2.0*K2;
    vec3  h = max( 0.5-vec3(dot(a,a), dot(b,b), dot(c,c) ), 0.0 );
    vec3  n = h*h*h*h*vec3( dot(a,hash(i+0.0)), dot(b,hash(i+o)), dot(c,hash(i+1.0)));
    return dot( n, vec3(70.0) );
}
float fbm(vec2 p) {
    float f = 0.0;
    float w = 0.5;
    for (int i = 0; i < 5; i++) { // Reduced to 5 for smoother, less chaotic waves
        f += w * noise(p);
        p *= 2.0; // Smoother scale multiplier
        w *= 0.5;
    }
    return f;
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    // Lowered threshold to 0.15 so it ONLY targets the dark background
    // Any text (white, grey, colors) will be completely untouched and will not darken.
    if (lum < 0.15) {
        vec2 uv = v_uv;
        uv.x *= u_resolution.x / u_resolution.y;
        
        // Scale back up to make the waves broader and calmer
        vec2 p = uv * 2.8; 
        float t = u_time * 0.12; // Slower, calmer time
        
        // Simpler domain warping to create gentle swirling instead of crashing
        vec2 q = vec2(fbm(p + vec2(t, t)), fbm(p - vec2(t, t)));
        vec2 r = vec2(fbm(p + q + vec2(t, -t)), fbm(p + q - vec2(t, t)));
        float n = fbm(p + r);
        n = smoothstep(0.1, 0.9, n * 0.5 + 0.5); // Softer contrast
        
        // Foam generation only on highest, gentlest peaks
        float foam = smoothstep(0.75, 0.95, n);
        
        // Mix the darkest parts of the background with navy
        vec3 tintedBg = mix(texColor.rgb, vec3(0.002, 0.01, 0.03), 0.7);
        
        // Darker blue for the wave bodies, bright cyan/white for the foam
        vec3 waveColor = vec3(0.02, 0.08, 0.2) * pow(n, 2.0);
        vec3 foamColor = vec3(0.3, 0.5, 0.7) * foam * 0.8;
        
        o_color = vec4(tintedBg + waveColor + foamColor, texColor.a);
    } else {
        // Leave all text and brighter colors exactly as they are
        o_color = texColor;
    }
}
