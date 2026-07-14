#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

float hash(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(
        mix(hash(i + vec2(0.0, 0.0)), hash(i + vec2(1.0, 0.0)), f.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float f = 0.0;
    float amp = 0.5;
    for(int i = 0; i < 4; i++) {
        f += amp * noise(p);
        p *= 2.0;
        amp *= 0.5;
    }
    return f;
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));
    
    if (lum < 0.45) {
        vec2 uv = v_uv;
        uv.x *= u_resolution.x / u_resolution.y;
        
        // This simulates the surface of the ocean viewed from above
        float t = u_time * 0.5;
        
        // Two layers of noise scrolling in slightly different directions
        float n1 = fbm(uv * 3.0 + vec2(t * 0.2, t * 0.1));
        float n2 = fbm(uv * 5.0 - vec2(t * 0.1, t * 0.2));
        
        // Combine them into a heightmap
        float height = (n1 + n2) * 0.5;
        
        // Create the illusion of light hitting the peaks of the waves
        vec2 dx = vec2(0.01, 0.0);
        vec2 dy = vec2(0.0, 0.01);
        
        // Calculate normals (slope) for lighting
        float hx = fbm((uv + dx) * 3.0) - fbm((uv - dx) * 3.0);
        float hy = fbm((uv + dy) * 3.0) - fbm((uv - dy) * 3.0);
        vec3 normal = normalize(vec3(hx, hy, 1.0));
        
        // Fake light source
        vec3 lightDir = normalize(vec3(0.5, 0.5, 1.0));
        
        // Diffuse lighting
        float diffuse = max(dot(normal, lightDir), 0.0);
        
        // Specular lighting (the bright sun glints on the water)
        vec3 viewDir = vec3(0.0, 0.0, 1.0);
        vec3 halfDir = normalize(lightDir + viewDir);
        float specular = pow(max(dot(normal, halfDir), 0.0), 32.0);
        
        // Water colors
        vec3 deepWater = vec3(0.0, 0.01, 0.04);
        vec3 shallowWater = vec3(0.02, 0.08, 0.15);
        vec3 reflection = vec3(0.2, 0.4, 0.6);
        
        // Mix based on height and light
        vec3 color = mix(deepWater, shallowWater, height);
        color += reflection * diffuse * 0.3;
        color += reflection * specular * 0.8;
        
        o_color = vec4(max(texColor.rgb, color), texColor.a);
    } else {
        o_color = texColor;
    }
}
