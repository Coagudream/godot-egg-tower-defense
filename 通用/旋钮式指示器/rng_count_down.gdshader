shader_type canvas_item;

uniform float value : hint_range(0.0, 1.0) = 0.68; // 修正了范围建议
uniform int segments = 1;
uniform float radius = -0.672;
uniform float hollow_radius = 0.0;
uniform float margin : hint_range(0.0, 1.0) = 0.0;
uniform float rotation : hint_range(-1.0, 1.0);
uniform float progress_rotation : hint_range(-1.0, 1.0);
uniform sampler2D gradient : source_color;
uniform bool use_value_gradient = false;
uniform sampler2D radius_curve;
// 新增：控制平滑度的变量，值越小越锐利，越大越模糊
uniform float smoothing : hint_range(0.0, 0.1) = 0.01; 
uniform vec4 back_ground :source_color = vec4 (0,0,0,1);

vec4 get_gradient_color(sampler2D src, float position) {
    position = clamp(position, 0.01, 0.99);
    return texture(src, vec2(position, 0.5));
}

float map_range(float min1, float max1, float min2, float max2, float v) {
    float p = (v - min1) / (max1 - min1);
    return p * (max2 - min2) + min2;
}

vec2 rotate_uv(vec2 uv, float p_rotation){
    float mid = 0.5;
    return vec2(
        cos(p_rotation) * (uv.x - mid) + sin(p_rotation) * (uv.y - mid) + mid,
        cos(p_rotation) * (uv.y - mid) - sin(p_rotation) * (uv.x - mid) + mid
    );
}

// 修改：使用 smoothstep 实现圆环边缘平滑
float circle_shape(vec2 uv, float p_radius, float p_smoothing) {
    float d = distance(vec2(0.5), uv);
    // 从 p_radius 到 p_radius - p_smoothing 进行平滑过渡
    return smoothstep(p_radius, p_radius - p_smoothing, d);
}

float radial_shape(vec2 uv, int p_segments) {
    uv -= 0.5;
    float radial = atan(uv.y, uv.x);
    radial = map_range(-PI, PI, 0.0, float(p_segments), radial);
    return mod(radial, 1.0);
}

void fragment() {
    vec2 uv = UV;
    uv = rotate_uv(uv, PI/2.0); 
    uv = rotate_uv(uv, rotation * PI);
    
    float t = radial_shape(uv, 1);
    if (use_value_gradient) {
        t = value;
    }
    
    // 获取半径曲线值（默认为1.0）
    float radius_t = texture(radius_curve, vec2(radial_shape(uv, 1), 0.5)).r;
    if (radius_t == 0.0) radius_t = 1.0; // 防止未贴图时变0

    // 1. 处理分段(Segments)平滑
    float shape_radial = radial_shape(uv, segments);
    float border_size = (1.0 - margin) / 2.0;
    // 使用 smoothstep 处理分段边缘
    float segment_mask = smoothstep(border_size - smoothing, border_size, shape_radial) 
                       * (1.0 - smoothstep(1.0 - border_size - smoothing, 1.0 - border_size, shape_radial));

    // 2. 处理进度条(Arc)末端平滑
    vec2 arc_uv = rotate_uv(uv, progress_rotation * PI);
    float arc_radial = radial_shape(arc_uv, 1);
    float arc_mask = 1.0 - smoothstep(value - smoothing, value, arc_radial);

    // 3. 处理圆环内外径平滑
    float current_radius = radius * radius_t;
    float current_hollow = hollow_radius * radius_t;
    
    float outer_circle = circle_shape(uv, current_radius, smoothing);
    float inner_circle = circle_shape(uv, current_hollow, smoothing);
    float ring_mask = outer_circle * (1.0 - inner_circle);

    // 最终合成 Alpha
    float final_alpha = segment_mask * arc_mask * ring_mask;

    vec4 gradient_color = get_gradient_color(gradient, t);
	
	vec2 back_uv = uv + vec2(0,-TEXTURE_PIXEL_SIZE.y);
	vec4 color_back = texture(TEXTURE,back_uv);
	color_back.rgb = back_ground.rgb;
    COLOR = vec4(gradient_color.rgb, final_alpha);
	
	
}