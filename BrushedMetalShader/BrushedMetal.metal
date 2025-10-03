//
//  Shaders.metal
//  OpenHome Widget
//
//  Created by Jolon on 28/9/2025.
//

#include <metal_stdlib>
using namespace metal;

// White noise: random, uncorrelated, uniform in [0,1]
float whiteNoise(float2 uv) {
    return fract(sin(dot(uv, float2(12.9898, 78.233))) * 43758.5453);
}

// Value noise: smooth, gradual random changes (like a low-res noise texture)
float valueNoise(float2 st) {
    float2 i = floor(st);
    float2 f = fract(st);
    float a = whiteNoise(i);
    float b = whiteNoise(i + float2(1.0, 0.0));
    float c = whiteNoise(i + float2(0.0, 1.0));
    float d = whiteNoise(i + float2(1.0, 1.0));
    float2 u = f*f*(3.0-2.0*f);
    return mix(a, b, u.x) + (c - a)*u.y*(1.0 - u.x) + (d - b)*u.x*u.y;
}

[[ stitchable ]]
half4 brushedMetalProcedural(float2 position, float2 size, 
                             float streakDensity,       // controls streak frequency (g)
                             float highlightScale,      // controls highlight cloudiness (l)
                             float streakStrength,      // weight of fine streaks in final color
                             float highlightStrength,   // weight of highlight in final color
                             float grainLength,         // grainLength controls streak segment length and interruption probability.
                             float highlightOffset) {   // highlightOffset allows interactive horizontal movement of the highlight via SwiftUI slider.
    float2 uv = position / size;
    float g = 0.0, l = 0.0;
    const float N = 16.0;
    
    // Both streaks and highlight now use value noise for spatial coherence.
    for (float i = 0.0; i < N; i += 1.0) {
        // Streak density is now multiplied for much finer, sharper lines.
        // Horizontal streaks with random length modulated by grainLength.
        float streakBase = uv.y * streakDensity * 16.0;
        float breakup = uv.x * grainLength;
        g += sqrt(1.0 / N) * (-0.5 + valueNoise(float2(streakBase, i + breakup)));
        // Broad highlight: cloudy, value noise, slow-changing in x and y
        float2 highlightCoord = float2(0.0, 0.5) + uv * float2(highlightScale, 0.004) + i * float2((10.0 + 1.0 / N) / 256.0, 0.0);
        highlightCoord.x += highlightOffset * 0.05;
        l += sqrt(1.0 / N) * (-0.5 + valueNoise(highlightCoord * 64.0)); // 64.0 for visible clouds
    }
    l = exp(4.0 * l - 1.5);
    g = exp(1.2 * g - 1.5);
    float v = streakStrength * g + highlightStrength * l + 2.0 * g * l;
    float3 col = float3(v);
    col = pow(col, float3(1.0 / 2.2));
    return half4(half3(col), 1.0);
}

