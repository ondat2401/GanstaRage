Shader "Stylized/LoopedWaveStreak"
{
    Properties
    {
        _MainTex ("Wave / Streak Texture", 2D) = "white" {}
        _Color ("Color", Color) = (0,0,0,1)

        _Alpha ("Alpha", Range(0,1)) = 0.3

        _ScrollSpeed ("Scroll Speed", Float) = 1
        _Repeat ("Repeat Count", Range(1,20)) = 6

        _FadePower ("Edge Fade", Range(0.1,5)) = 2
    }

    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" }
        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
            };

            sampler2D _MainTex;
            float4 _Color;
            float _Alpha;
            float _ScrollSpeed;
            float _Repeat;
            float _FadePower;

            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                // Repeat UV (number of waves)
                float2 uv = i.uv;
                uv.y *= _Repeat;

                // Loop scrolling
                uv.y += _Time.y * _ScrollSpeed;
                uv.y = frac(uv.y);

                // Sample texture
                float wave = tex2D(_MainTex, uv).r;

                // Fade top & bottom (smooth)
                float edgeFade = pow(
                    saturate(1 - abs(i.uv.y * 2 - 1)),
                    _FadePower
                );

                float alpha = wave * _Alpha * edgeFade;

                return fixed4(_Color.rgb, alpha);
            }
            ENDHLSL
        }
    }
}
