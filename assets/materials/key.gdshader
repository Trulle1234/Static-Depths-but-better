shader_type canvas_item;

uniform vec4 key_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float similarity : hint_range(0.0, 1.0) = 0.15;
uniform float smoothness : hint_range(0.0, 1.0) = 0.08;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float dist = distance(tex.rgb, key_color.rgb);
	float alpha = smoothstep(similarity, similarity + smoothness, dist);
	COLOR = vec4(tex.rgb, tex.a * alpha);
}
