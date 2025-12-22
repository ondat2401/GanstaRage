Shader "Stylized/WaterTransparentWave"
{
    Properties
    {
        [Header(Base)]
        _WaterColor ("Water Color", Color) = (0.3, 0.8, 0.9, 1)
        _Alpha ("Transparency", Range(0,1)) = 0.6

        [Header(Wave Layer)]
        _WaveTex ("Wave Texture", 2D) = "white" {}
        _WaveColor ("Wave Color", Color) = (1,1,1,1)
        _WaveSpeed ("Wave Speed", Float) = 0.2
        _WaveStrength ("Wave Strength", Range(0,1)) = 0.15
    }

    SubShader
    {
        Tags
        {
            "RenderType"="Transparent"
            "Queue"="Transparent"
        }

        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            struct Attributes
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionHCS : SV_POSITION;
                float2 uv : TEXCOORD0;
            };

            sampler2D _WaveTex;
            float4 _WaveTex_ST;

            float4 _WaterColor;
            float4 _WaveColor;
            float _WaveSpeed;
            float _WaveStrength;
            float _Alpha;

            Varyings vert (Attributes v)
            {
                Varyings o;
                o.positionHCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = TRANSFORM_TEX(v.uv, _WaveTex);
                return o;
            }

            half4 frag (Varyings i) : SV_Target
            {
                // Base water color
                half3 baseColor = _WaterColor.rgb;

                // Wave UV scroll
                float2 waveUV = i.uv;
                waveUV.x += _Time.y * _WaveSpeed;
                waveUV.y += _Time.y * (_WaveSpeed * 0.5);

                // Sample wave texture
                float wave = tex2D(_WaveTex, waveUV).r;

                // Add wave layer on top
                baseColor += wave * _WaveColor.rgb * _WaveStrength;

                return half4(baseColor, _Alpha);
            }
            ENDHLSL
        }
    }
}
