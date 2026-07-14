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
        
        vec2 p = uv * 1.5;
        float t = u_time * 0.2;
        
        // Fluid math to create sweeping diagonal folds
        for(float i = 1.0; i < 5.0; i++) {
            p *= rot(0.2); // Diagonal sweep
            p.x += 0.3 / i * sin(i * p.y + t) + 0.5;
            p.y += 0.3 / i * cos(i * p.x + t) - 0.5;
        }
        
        // The sine function creates repeating light/dark bands,
        // and using pow() sharpens them into thin highlights (specular reflections)
        float fold = sin(p.x * 2.0 + p.y * 1.0);
        float highlight = pow(fold * 0.5 + 0.5, 3.0); 
        float shadow = smoothstep(0.0, 1.0, fold * 0.5 + 0.5);
        
        // Colors extracted from reference image
        vec3 baseDark = vec3(0.01, 0.04, 0.10);  // Deepest blue/black
        vec3 baseMid = vec3(0.05, 0.15, 0.25);   // Mid blue
        vec3 shineColor = vec3(0.35, 0.65, 0.90); // Cyan/Ice blue highlight
        
        // Build the surface color
        vec3 color = mix(baseDark, baseMid, shadow);
        // Add the sharp bright highlights on the "ridges" of the folds
        color += shineColor * highlight * 0.8;
        
        o_color = vec4(max(texColor.rgb, color), texColor.a);
    } else {
        o_color = texColor;
    }
}
