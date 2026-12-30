#pragma header

uniform float amount;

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

    gl_FragColor = vec4(r, ga.x, b, ga.y);
}
