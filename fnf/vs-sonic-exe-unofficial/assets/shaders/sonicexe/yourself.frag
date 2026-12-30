#pragma header

uniform float amount;
uniform float grayness;
uniform float pixelsize;
uniform float flash;

void main()
{
    vec2 uv = openfl_TextureCoordv;
    if (pixelsize > 1.0)
    {
        vec2 size = openfl_TextureSize.xy / pixelsize;
        uv = floor(uv * size) / size;
    }

    // Pincushion direction times radius is the original displacement vector.
    vec2 delta = uv - 0.5;
    vec2 shift = delta * (amount * dot(delta, delta));
    vec3 rgb = vec3(texture2D(bitmap, uv - 0.3 * shift).r,
                    texture2D(bitmap, uv - 0.15 * shift).g,
                    texture2D(bitmap, uv - 0.075 * shift).b);
    float alpha = texture2D(bitmap, uv).a;
    rgb = rgb * abs(1.0 - grayness) + vec3(dot(rgb, vec3(0.25))) * grayness;
    // The source brightness cancels the contrast bias at saturation 1.
    gl_FragColor = vec4(rgb * (1.0 + 4.0 * flash), alpha);
}
