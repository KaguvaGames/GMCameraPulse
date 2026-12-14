// GMCamera: the camera's own NV12 picture to RGB. gm_BaseTexture = Y (one byte per pixel), u_chroma = U and V at half
// the size. The same coefficients as source/src/core/cam_convert.cpp.
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform sampler2D u_chroma;
uniform vec3 u_range;   // Y offset, Y scale, U/V scale
uniform vec4 u_matrix;  // R from V, G from U, G from V, B from U

void main()
{
    float y = (texture2D(gm_BaseTexture, v_vTexcoord).r - u_range.x) * u_range.y;
    vec2 c = (texture2D(u_chroma, v_vTexcoord).rg - vec2(128.0 / 255.0)) * u_range.z;
    vec3 rgb = vec3(y + u_matrix.x * c.y, y - u_matrix.y * c.x - u_matrix.z * c.y, y + u_matrix.w * c.x);
    gl_FragColor = v_vColour * vec4(clamp(rgb, 0.0, 1.0), 1.0);
}
