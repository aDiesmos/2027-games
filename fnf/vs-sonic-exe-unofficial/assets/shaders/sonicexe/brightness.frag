#pragma header

uniform float brightness;
uniform float contrast;
uniform float saturation;

void main()
{
    vec4 color = flixel_texture2D(bitmap, openfl_TextureCoordv);
    float lum = dot(color.rgb, vec3(0.3086, 0.6094, 0.0820));
    vec3 rgb = mix(vec3(lum), color.rgb, saturation);
    float t = (1.0 - contrast) * 0.5;
    gl_FragColor = vec4(rgb * contrast + (t + brightness) * color.a, color.a);
}
