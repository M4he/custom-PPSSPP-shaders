#ifdef GL_ES
precision mediump float;
precision mediump int;
// For android, use this instead...
//precision highp float;
//precision highp int;
//
#endif

uniform sampler2D sampler0;
varying vec2 v_texcoord0;

// u_setting = user setting:
// u_setting.x (setting 1) ... contrast
// u_setting.y (setting 2) ... saturation
// u_setting.z (setting 3) ... colorfulness
// u_setting.w (setting 4) ... strength
uniform vec4 u_setting;

const vec3 RGB_Curve = vec3(8.0, 8.0, 8.0);
const vec3 RGB_C = vec3(0.36, 0.36, 0.34);
const mat3 RGB = mat3(
	 2.6714711726599600, -1.2672360578624100, -0.4109956021722270,
	-1.0251070293466400,  1.9840911624108900,  0.0439502493584124,
	 0.0610009456429445, -0.2236707508128630,  1.1590210416706100
);
const mat3 XYZ = mat3(
	 0.5003033835433160,  0.3380975732227390,  0.1645897795458570,
	 0.2579688942747580,  0.6761952591447060,  0.0658358459823868,
	 0.0234517888692628,  0.1126992737203000,  0.8668396731242010
);
const vec3 Btemp = (1.0 / (1.0 + exp(RGB_Curve / 2.0)));

vec3 mul(mat3 a, vec3 b) {
    return vec3(
        dot(a[0].xyz, b.xyz),
        dot(a[1].xyz, b.xyz),
        dot(a[2].xyz, b.xyz)
    );
}

void main() {
	vec3 inputColor = texture2D(sampler0, v_texcoord0.xy).xyz;

	vec3 B = inputColor;
	B = B * (1.0 - u_setting.x) + (0.5 * u_setting.x);
	B = ((1.0 / (1.0 + exp(-RGB_Curve * (B - RGB_C)))) / (-2.0 * Btemp + 1.0)) + (-Btemp / (-2.0 * Btemp + 1.0));

	float value = max(max(B.x, B.y), B.z);
	vec3 color = B / value;
	color = pow(abs(color), vec3(1.0 / u_setting.z));

	vec3 c0 = color * value;
	c0 = mul(XYZ, c0);
	float luma = dot(c0, vec3(0.30, 0.59, 0.11));
	c0 = (1.0 - u_setting.y) * luma + u_setting.y * c0;
	c0 = mul(RGB, c0);

    // the line below calculates lerp(inputColor, c0, u_setting.w)
    gl_FragColor.xyz = (1.0 - u_setting.w) * inputColor + u_setting.w * c0;
}
