shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;

varying vec3 world_position;

uniform vec3 deep_grass : source_color = vec3(0.16, 0.29, 0.16);
uniform vec3 meadow_grass : source_color = vec3(0.34, 0.47, 0.24);
uniform vec3 dry_grass : source_color = vec3(0.48, 0.43, 0.27);
uniform vec3 stone_tint : source_color = vec3(0.37, 0.39, 0.35);
uniform float color_scale = 0.34;

float hash(vec2 p) {
    p = fract(p * vec2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return fract(p.x * p.y);
}
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
               mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0)), f.x), f.y);
}
void vertex() {
    world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}
void fragment() {
    vec2 p = world_position.xz;
    float broad = noise(p * 0.22);
    float fine = noise(p * 1.8);
    float patch = noise(p * 0.075);
    vec3 color = mix(deep_grass, meadow_grass, smoothstep(0.18, 0.82, broad));
    color = mix(color, dry_grass, smoothstep(0.66, 0.88, patch) * 0.45);
    color *= 0.91 + fine * 0.16;
    float slope = 1.0 - clamp(NORMAL.y, 0.0, 1.0);
    color = mix(color, stone_tint, smoothstep(0.30, 0.72, slope) * 0.62);
    ALBEDO = color;
    ROUGHNESS = 0.96;
}
