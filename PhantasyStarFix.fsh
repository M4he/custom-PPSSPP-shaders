#ifdef GL_ES
precision mediump float;
precision mediump int;
#endif

varying vec2 v_texcoord0;
uniform sampler2D sampler0;
// u_setting = user setting:
// u_setting.x (setting 1) ... top/bottom width
// u_setting.y (setting 2) ... left/right width
// u_setting.z (setting 3) ... symmetric mode toggle
uniform vec4 u_setting;

void main()
{
  vec3 rgb = texture2D(sampler0, v_texcoord0.xy).rgb;
  vec4 color = vec4(rgb, 1.0);
  if (u_setting.z < 0.5) {
    // non-symmetric mode, only right and bottom edges
    if (v_texcoord0.y > 1.0 - u_setting.x) {
      // bottom edge
      color = vec4(0.0, 0.0, 0.0, 1.0);
    } else {
      if (v_texcoord0.x > 1.0 - u_setting.y) {
        // right edge
        color = vec4(0.0, 0.0, 0.0, 1.0);
      }
    }
  } else {
    // symmetric mode, mirror left/right and top/bottom edges
    if (v_texcoord0.y < u_setting.x || v_texcoord0.y > 1.0 - u_setting.x) {
      // top/bottom edge
      color = vec4(0.0, 0.0, 0.0, 1.0);
    } else {
      if (v_texcoord0.x < u_setting.y || v_texcoord0.x > 1.0 - u_setting.y) {
        // left/right edge
        color = vec4(0.0, 0.0, 0.0, 1.0);
      }
    }
  }
  gl_FragColor = color;
}