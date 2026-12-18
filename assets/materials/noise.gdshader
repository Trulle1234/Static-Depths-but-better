shader_type canvas_item;

uniform float fps : hint_range(0.0, 120.0) = 30.0;
uniform uint seed = 0u;
uniform float pixel_size : hint_range(1.0, 64.0) = 1.0;

uniform bool color = true;
uniform bool on = false;

varying vec2 local_pos;

uint hash(uint x) {
	x = ((x >> 16u) ^ x) * 0x45d9f3bu;
	x = ((x >> 16u) ^ x) * 0x45d9f3bu;
	x = (x >> 16u) ^ x;
	return x;
}

vec3 random_color(uvec3 coord) {
	uint base = hash(coord.x + hash(coord.y + hash(coord.z)));
	if (color) {
		float r = float(hash(base + 1u)) / 4294967295.0;
		float g = float(hash(base + 2u)) / 4294967295.0;
		float b = float(hash(base + 3u)) / 4294967295.0;
		return vec3(r, g, b);
	} else {
		float c = float(hash(base + 1u)) / 4294967295.0;
		return vec3(c);
	}
}

void vertex() {
	local_pos = VERTEX;
}

void fragment() {
	vec2 cell = floor(local_pos / pixel_size);
	vec2 center = (cell + 0.5) * pixel_size;
	
	mat2 pos_mat = mat2(dFdx(local_pos), dFdy(local_pos));
	mat2 uv_mat = mat2(dFdx(UV), dFdy(UV));
	vec2 pixel_uv = UV + uv_mat * inverse(pos_mat) * (center - local_pos);
	
	float alpha = texture(TEXTURE, pixel_uv).a;
	
	if (alpha < 0.5) {
		discard;
	}

	uint stepped_time = uint(floor(TIME * fps));
	vec3 color_noise = random_color(uvec3(uvec2(ivec2(cell)), stepped_time + seed));

	if (on) {
		COLOR = vec4(color_noise, 1.0);
	}
}
