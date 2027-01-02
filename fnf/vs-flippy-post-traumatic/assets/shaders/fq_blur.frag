#pragma header
// fq_blur: MME "blur" camera filter (edge blur + vignette), optimised 2026-11-29: the 24 Poisson taps are unrolled with
// literal offsets (was an if-chain lookup per tap), read with texture2D (camera filter: flixel_texture2D's branches
// blocked loop optimisation on ANGLE), and a blur under 4 px uses an 8-tap subset of the same disk.
#define EDGE_SOFTNESS 0.5
#define MAX_BLUR 14.0
uniform float iTime;
uniform float iFocusRadius;

void main() {
    vec2 uv = openfl_TextureCoordv;
    float aspect = openfl_TextureSize.x / openfl_TextureSize.y;
    float dist = length((uv - 0.5) * vec2(aspect, 1.0));
    float blurMask = smoothstep(iFocusRadius - EDGE_SOFTNESS, iFocusRadius + EDGE_SOFTNESS, dist);

    vec3 sharp = texture2D(bitmap, uv).rgb;
    vec3 col = sharp;
    if (blurMask >= 0.001) {
        float blurRadius = blurMask * MAX_BLUR;
        vec2 r = blurRadius / openfl_TextureSize;
        vec3 acc = vec3(0.0);
        vec3 blurred;
        if (blurRadius < 4.0) {
        acc += texture2D(bitmap, uv + vec2(-0.326, -0.406) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.840, -0.074) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.203, 0.621) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.962, -0.195) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.519, 0.767) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.185, -0.893) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.792, 0.598) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.734, -0.678) * r).rgb;
            blurred = acc / 8.0;
        } else {
        acc += texture2D(bitmap, uv + vec2(-0.326, -0.406) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.840, -0.074) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.696, 0.457) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.203, 0.621) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.962, -0.195) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.473, -0.480) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.519, 0.767) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.185, -0.893) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.507, 0.064) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.896, 0.412) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.322, -0.933) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.792, 0.598) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.124, 0.321) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.551, 0.819) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.734, -0.678) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.145, 0.926) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.271, -0.659) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.623, -0.671) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.647, 0.478) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.941, 0.314) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.342, 0.897) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.489, -0.218) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(0.812, -0.421) * r).rgb;
        acc += texture2D(bitmap, uv + vec2(-0.078, -0.712) * r).rgb;
            blurred = acc / 24.0;
        }
        col = mix(sharp, blurred, blurMask);
    }

    vec2 v = uv - 0.5;
    col *= 1.0 - dot(v, v) * 0.25;
    gl_FragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}
