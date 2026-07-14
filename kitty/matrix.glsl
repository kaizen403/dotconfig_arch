#version 330 core
in vec2 v_uv;
out vec4 o_color;
uniform sampler2D u_input;
uniform float u_time;
uniform vec2 u_resolution;

// A very popular Matrix Rain shader adapted for CRTty

float text(vec2 fragCoord)
{
    vec2 uv = mod(fragCoord.xy, 16.0);
    vec2 block = fragCoord.xy / 16.0;
    uv = uv / 16.0 + floor(block);
    uv *= u_resolution.y / 20.0;
    return fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
}

void main()
{
    vec4 texColor = texture(u_input, v_uv);
    float lum = dot(texColor.rgb, vec3(0.299, 0.587, 0.114));

    if(lum < 0.45) {
        vec2 uv = v_uv * u_resolution;
        vec2 p = uv / u_resolution.y;

        // Create the matrix rain grid
        vec2 grid = vec2(50.0, 50.0);
        vec2 id = floor(p * grid);
        
        // Use pseudo-random speed for each column
        float speed = fract(sin(id.x * 314.159) * 43758.5453) * 0.5 + 0.2;
        
        // Move the drop
        float dropY = fract(p.y * grid.y - u_time * speed * 10.0);
        
        // Calculate intensity based on distance from drop head
        float intensity = smoothstep(0.0, 0.2, dropY) * smoothstep(1.0, 0.2, dropY);
        
        // Randomly skip some columns so it's not a solid wall
        intensity *= step(0.3, fract(sin(id.x * 12.9898) * 43758.5453));

        // Create "symbols" using high frequency noise
        float charNoise = step(0.5, fract(sin(dot(floor(p * grid * vec2(1.0, u_time*5.0)), vec2(12.9898,78.233))) * 43758.5453));
        
        // Matrix Green color
        vec3 matrixColor = vec3(0.1, 0.8, 0.2) * intensity * charNoise;

        // Bright white head of the drop
        float head = smoothstep(0.9, 1.0, dropY);
        matrixColor += vec3(0.8, 1.0, 0.8) * head * intensity;

        // Keep it subtle
        matrixColor *= 0.5;

        // Blend with existing background
        vec3 blended = max(texColor.rgb, matrixColor);
        o_color = vec4(blended, texColor.a);
    } else {
        o_color = texColor;
    }
}
