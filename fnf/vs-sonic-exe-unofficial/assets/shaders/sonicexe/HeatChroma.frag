#pragma header

uniform float iTime;
uniform float amount;
uniform sampler2D distortTexture;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    vec2 map_uv = vec2(uv.x, fract(uv.y - iTime * 0.05));
    vec2 offset = (flixel_texture2D(distortTexture, map_uv).xy - 0.5) * (0.018 * pow(uv.y, 1.4));

    vec2 st = uv - 0.5;
    float d = dot(st, st);
    vec2 base = 0.5 + st + offset;
    vec2 shrink = st * d;

    float r = flixel_texture2D(bitmap, base - shrink * (0.3 * amount)).r;
    vec2 ga = flixel_texture2D(bitmap, base - shrink * (0.15 * amount)).ga;
    float b = flixel_texture2D(bitmap, base - shrink * (0.075 * amount)).b;

    gl_FragColor = vec4(r, ga.x, b, ga.y);
}
