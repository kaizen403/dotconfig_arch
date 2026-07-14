#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

vec2 hash22(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xx + p3.yz) * p3.zy);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    float a = dot(hash22(i), f);
    float b = dot(hash22(i + vec2(1.0, 0.0)), f - vec2(1.0, 0.0));
    float c = dot(hash22(i + vec2(0.0, 1.0)), f - vec2(0.0, 1.0));
    float d = dot(hash22(i + vec2(1.0, 1.0)), f - vec2(1.0, 1.0));

    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

void addWave(
    inout float h,
    inout vec2 grad,
    vec2 p,
    float t,
    vec2 dir,
    float amp,
    float freq,
    float speed,
    float phase
) {
    float theta = dot(p, dir) * freq - t * speed + phase;
    h += amp * sin(theta);
    grad += dir * (amp * freq * cos(theta));
}

void main() {
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));

    if (lum < 0.45) {
        float aspect = u_resolution.x / u_resolution.y;
        vec2 p = (v_uv * 2.0 - 1.0) * vec2(aspect, 1.0);
        float t = u_time * 0.55;

        vec2 warp = vec2(noise(p * 0.35 + vec2(t * 0.11, 0.0)), noise(p * 0.35 - vec2(0.0, t * 0.09)));
        p += (warp - 0.5) * 0.8;

        float h = 0.0;
        vec2 grad = vec2(0.0);

        // Rougher waves (higher amplitude, slightly higher frequency/speed)
        addWave(h, grad, p, t, normalize(vec2(0.90, 0.40)), 0.24, 3.2, 1.20, 0.1);
        addWave(h, grad, p, t, normalize(vec2(-0.70, 0.75)), 0.16, 4.2, 1.40, 1.9);
        addWave(h, grad, p, t, normalize(vec2(0.35, -0.94)), 0.12, 6.0, 1.70, 2.7);
        addWave(h, grad, p, t, normalize(vec2(-0.98, -0.18)), 0.09, 7.5, 2.00, 4.0);

        // Stronger normals for rougher look
        vec3 normal = normalize(vec3(-grad.x * 1.5, -grad.y * 1.5, 1.0));
        vec3 viewDir = vec3(0.0, 0.0, 1.0);
        vec3 lightDir = normalize(vec3(0.45, -0.30, 0.84));

        float fresnel = pow(1.0 - max(dot(normal, viewDir), 0.0), 4.0);
        float specular = pow(max(dot(reflect(-lightDir, normal), viewDir), 0.0), 90.0) * 0.32;

        // Darker colors
        vec3 deep = vec3(0.002, 0.008, 0.025);
        vec3 mid = vec3(0.005, 0.020, 0.050);
        vec3 crestTint = vec3(0.015, 0.060, 0.120);

        float hN = smoothstep(-0.40, 0.40, h);
        vec3 water = mix(mid, deep, smoothstep(-0.20, 0.30, h));
        water = mix(water, crestTint, smoothstep(0.10, 0.40, h) * 0.5);

        // More foam
        float crest = smoothstep(0.05, 0.40, h + (1.0 - normal.z) * 0.5);
        float foamTex = noise(p * 3.0 + vec2(t * 0.4, -t * 0.3)) * 0.5 + 0.5;
        float foam = crest * smoothstep(0.35, 0.80, foamTex) * 0.85;

        vec3 color = water;
        color += vec3(0.04, 0.09, 0.16) * fresnel * 0.3; // Darker fresnel
        color += vec3(0.6, 0.7, 0.8) * specular; // Slightly dimmer specular
        color += vec3(0.75, 0.85, 0.95) * foam; // Brighter, more prominent foam

        color *= mix(0.82, 1.0, hN);

        o_color = vec4(max(texColor.rgb, color), texColor.a);
    } else {
        o_color = texColor;
    }
}
