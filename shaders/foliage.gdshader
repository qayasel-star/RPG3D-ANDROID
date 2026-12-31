shader_type spatial;
render_mode cull_disabled, diffuse_burley, specular_schlick_ggx;

varying vec3 world_position;

uniform vec4 leaf_color : source_color = vec4(0.17, 0.39, 0.22, 1.0);
uniform float wind_strength = 0.10;
uniform float wind_speed = 1.2;
uniform float color_variation = 0.12;

void vertex() {
    vec3 world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
    world_position = world_pos;
    float height_factor = clamp(VERTEX.y * 0.45 + 0.45, 0.0, 1.0);
    float sway = sin(TIME * wind_speed + world_pos.x * 0.7 + world_pos.z * 0.45);
    VERTEX.x += sway * wind_strength * height_factor;
    VERTEX.z += cos(TIME * wind_speed * 0.72 + world_pos.z) * wind_strength * 0.45 * height_factor;
}
void fragment() {
    float variation = sin(world_position.x * 3.0 + world_position.z * 2.0) * color_variation;
    ALBEDO = leaf_color.rgb * (0.92 + variation);
    ROUGHNESS = 0.88;
}
