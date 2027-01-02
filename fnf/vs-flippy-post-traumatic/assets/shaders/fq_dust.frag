#pragma header
// fq_dust: MME "dust" camera filter, smoke part only (2026-11-29). The ash particles are sprites now
// (PlayGamaState fqAshSetup/fqAshUpdate): looping over them for every pixel took ~60% of the frame.
// The texture is read with texture2D (camera filter: no colour transform; flixel_texture2D's branches slow ANGLE).
uniform float iTime;
uniform float iAshCount;
uniform float iAshSpeed;
uniform float iSmokeAmt;
uniform vec2 iCameraPos;
uniform float iCameraZoom;

float ash_hash2(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

float ash_noise(vec2 p) {
    vec2 i = floor(p); vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    return mix(
        mix(ash_hash2(i), ash_hash2(i + vec2(1.0, 0.0)), u.x),
        mix(ash_hash2(i + vec2(0.0, 1.0)), ash_hash2(i + vec2(1.0, 1.0)), u.x),
        u.y);
}

float ash_fbm(vec2 p) {
    float v = 0.0; float a = 0.5;
    for (int i = 0; i < 4; i++) {
        v += a * ash_noise(p);
        p *= 2.1;
        a *= 0.5;
    }
    return v;
}

void main() {
    vec2 uv = openfl_TextureCoordv;
    vec4 gamePixel = texture2D(bitmap, uv);
    float t = iTime;

    vec2 camWorld = iCameraPos / openfl_TextureSize;
    vec2 smokeUV = (uv - 0.5) / iCameraZoom + 0.5;
    smokeUV = smokeUV * vec2(2.0, 1.5) + vec2(t * 0.03, t * 0.02) + (camWorld * 0.2);

    float smoke = ash_fbm(smokeUV) * iSmokeAmt;
    smoke *= uv.y * 0.8;
    vec3 smokeCol = vec3(0.30, 0.28, 0.26) * smoke;

    float a = clamp(smoke * 2.0, 0.0, 1.0);
    gl_FragColor = vec4(mix(gamePixel.rgb, smokeCol, a), gamePixel.a);
}
