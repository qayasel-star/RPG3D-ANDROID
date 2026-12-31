shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, diffuse_burley, specular_schlick_ggx;

uniform vec4 shallow_color : source_color = vec4(0.20, 0.62, 0.67, 0.88);
uniform vec4 deep_color : source_color = vec4(0.035, 0.24, 0.34, 0.94);
uniform float wave_speed = 0.55;
uniform float wave_strength = 0.035;
uniform float sparkle_strength = 0.22;

void vertex() {
    vec3 p = VERTEX;
    float wave_a = sin(p.x * 4.0 + TIME * wave_speed) * cos(p.z * 3.1 + TIME * 0.7);
    float wave_b = sin(p.z * 6.0 - TIME * wave_speed * 0.8);
    VERTEX.y += (wave_a * 0.65 + wave_b * 0.35) * wave_strength;
}
void fragment() {
    float wave = sin(UV.x * 34.0 + TIME * 0.8) * cos(UV.y * 28.0 - TIME * 0.6);
    float edge = smoothstep(0.0, 0.9, UV.y) * 0.22;
    vec3 water = mix(deep_color.rgb, shallow_color.rgb, 0.5 + wave * 0.16 + edge);
    float sparkle = pow(max(wave, 0.0), 7.0) * sparkle_strength;
    ALBEDO = water + vec3(sparkle * 0.45, sparkle * 0.65, sparkle);
    METALLIC = 0.12;
    ROUGHNESS = 0.22;
    ALPHA = mix(deep_color.a, shallow_color.a, 0.5);
}
