#pragma header

uniform float amount;
uniform float brightness;
uniform float contrast;
uniform float saturation;

vec2 PincushionDistortion(in vec2 st, float d, float strength)
{
    return 0.5 + st * (1.0 - strength * d);
}

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec2 st = uv - 0.5;
    float d = dot(st, st);

    float r = flixel_texture2D(bitmap, PincushionDistortion(st, d, 0.3 * amount)).r;
    vec2 ga = flixel_texture2D(bitmap, PincushionDistortion(st, d, 0.15 * amount)).ga;
    float b = flixel_texture2D(bitmap, PincushionDistortion(st, d, 0.075 * amount)).b;

    vec3 col = vec3(r, ga.x, b);
    float a = ga.y;
    float lum = dot(col, vec3(0.3086, 0.6094, 0.0820));
    vec3 rgb = mix(vec3(lum), col, saturation);
    float t = (1.0 - contrast) * 0.5;
    gl_FragColor = vec4(rgb * contrast + (t + brightness) * a, a);
}
