// Upgrade NOTE: upgraded instancing buffer 'PinpinCustomLightingChecker' to new syntax.

// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/CustomLighting/Checker"
{
	Properties
	{
		[Header(Checker)][Space]_Color1("Color 1", Color) = (1,1,1,0)
		_Color2("Color 2", Color) = (0,0,0,0)
		[KeywordEnum(Default,Override)] _GlobalSettings("GlobalSettings", Float) = 0
		[Toggle(_WORLDSPACE_ON)] _WorldSpace("World Space", Float) = 0
		_Tiling("Tiling", Float) = 2
		_Offset("Offset", Vector) = (0,0,0,0)
		_TilingRatio("Tiling Ratio", Vector) = (1,1,0,0)
		[Header(Shadow)][Space]_ShadowColor1("Shadow Color", Color) = (0,0,0,0)
		_HueShift1("Hue Shift", Range( 0 , 1)) = 0
		_Color1NoiseScale("Color1NoiseScale", Float) = 0
		_MinMaxColor1Noise("MinMaxColor1Noise", Vector) = (0,1,0,0)
		_OverlayColor("OverlayColor", Color) = (0,0,0,0)
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampThreshold("Ramp Threshold", Range( -1 , 1)) = 0
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampSmooth("Ramp Smooth", Range( 0.01 , 2)) = 1
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_CastedShadowIntensity("Casted Shadow Intensity", Range( 0 , 1)) = 1
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_ShadowIntensity("Shadow Intensity", Range( 0 , 1)) = 1
		[Header(Specular)][Space][ShowIf(Advanced, Basic)]_SpecularColor("Specular Color", Color) = (1,1,1,1)
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularDistance("Specular Distance", Range( -1 , 1)) = 0
		[PowerSlider(8.0)][ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularPower("Specular Power", Range( 1 , 256)) = 8
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularSmoothness("Specular Smoothness", Range( 0 , 1)) = 0
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularIntensity("Specular Intensity", Range( 0 , 1)) = 0.3
		[Enum(Additive,0,Blend,1)][ShowIf(Advanced, Basic)]_RimOperationAdd_Blend("Rim Operation Add_Blend", Range( 0 , 1)) = 0
		[ShowIf(Advanced, Basic)]_RimThreshold("Rim Threshold", Range( -1 , 2)) = 1
		[ShowIf(Advanced, Basic)]_RimPower("Rim Power", Range( 0.01 , 10)) = 1
		[ShowIf(Advanced, Basic)]_RimSmoothness("Rim Smoothness", Range( 0 , 1)) = 1
		[ShowIf(Advanced, Basic)]_RimShadowOffset("Rim Shadow Offset", Range( -1 , 1)) = 0
		[ShowIf(Advanced, Basic)]_RimShadowPower("Rim Shadow Power", Range( 0.001 , 1)) = 0.4048279
		[ShowIf(Advanced, Basic)]_RimIntensity("Rim Intensity", Range( 0 , 1)) = 0
		[Header(Color Correction)][Space]_Contrast("Contrast", Range( 0 , 2)) = 1
		_Brightness("Brightness", Range( -1 , 1)) = 0
		_Saturation("Saturation", Range( 0 , 2)) = 1
		_Gamma("Gamma", Range( -1 , 3)) = 1
		_HueShift("Hue Shift", Range( 0 , 1)) = 0
		_EdgeOffset("EdgeOffset", Float) = 1
		_FoamOffset("FoamOffset", Float) = 1
		_EdgeColor("EdgeColor", Color) = (1,1,1,1)
		_FoamColor("FoamColor", Color) = (1,1,1,1)
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGINCLUDE
		#include "UnityPBSLighting.cginc"
		#include "UnityShaderVariables.cginc"
		#include "UnityCG.cginc"
		#include "Lighting.cginc"
		#pragma target 3.0
		#pragma multi_compile_instancing
		#pragma shader_feature_local _WORLDSPACE_ON
		#pragma shader_feature_local _GLOBALSETTINGS_DEFAULT _GLOBALSETTINGS_OVERRIDE
		struct Input
		{
			float3 worldPos;
			float2 uv_texcoord;
			float3 worldNormal;
		};

		struct SurfaceOutputCustomLightingCustom
		{
			half3 Albedo;
			half3 Normal;
			half3 Emission;
			half Metallic;
			half Smoothness;
			half Occlusion;
			half Alpha;
			Input SurfInput;
			UnityGIInput GIData;
		};

		uniform float Global_Contrast;
		uniform float4 _FoamColor;
		uniform float4 _EdgeColor;
		uniform float4 _OverlayColor;
		uniform float _HueShift1;
		uniform float4 _Color1;
		uniform float4 _Color2;
		uniform float _Color1NoiseScale;
		uniform float2 _MinMaxColor1Noise;
		uniform float2 _TilingRatio;
		uniform float _Tiling;
		uniform float3 _Offset;
		uniform float _EdgeOffset;
		uniform float _FoamOffset;
		uniform float4 _ShadowColor1;
		uniform float Global_RampThreshold;
		uniform float Global_RampSmooth;
		uniform float Global_CastedShadowIntensity;
		uniform float Global_ShadowIntensity;
		uniform float4 Global_Sky_Color;
		uniform float4 Global_Ground_Color;
		uniform float Global_SpecularDistance;
		uniform float Global_SpecularPower;
		uniform float Global_SpecularSmoothness;
		uniform float Global_SpecularIntensity;
		uniform float Global_Brightness;
		uniform float Global_Saturation;
		uniform float Global_Gamma;

		UNITY_INSTANCING_BUFFER_START(PinpinCustomLightingChecker)
			UNITY_DEFINE_INSTANCED_PROP(float4, _SpecularColor)
#define _SpecularColor_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _Contrast)
#define _Contrast_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _Brightness)
#define _Brightness_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularIntensity)
#define _SpecularIntensity_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularSmoothness)
#define _SpecularSmoothness_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularPower)
#define _SpecularPower_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularDistance)
#define _SpecularDistance_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RimOperationAdd_Blend)
#define _RimOperationAdd_Blend_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RimIntensity)
#define _RimIntensity_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _Saturation)
#define _Saturation_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RimSmoothness)
#define _RimSmoothness_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RimShadowPower)
#define _RimShadowPower_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RimShadowOffset)
#define _RimShadowOffset_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RimThreshold)
#define _RimThreshold_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _ShadowIntensity)
#define _ShadowIntensity_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _CastedShadowIntensity)
#define _CastedShadowIntensity_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RampSmooth)
#define _RampSmooth_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RampThreshold)
#define _RampThreshold_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _HueShift)
#define _HueShift_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _RimPower)
#define _RimPower_arr PinpinCustomLightingChecker
			UNITY_DEFINE_INSTANCED_PROP(float, _Gamma)
#define _Gamma_arr PinpinCustomLightingChecker
		UNITY_INSTANCING_BUFFER_END(PinpinCustomLightingChecker)


		float3 HSVToRGB( float3 c )
		{
			float4 K = float4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
			float3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
			return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
		}


		float3 RGBToHSV(float3 c)
		{
			float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
			float4 p = lerp( float4( c.bg, K.wz ), float4( c.gb, K.xy ), step( c.b, c.g ) );
			float4 q = lerp( float4( p.xyw, c.r ), float4( c.r, p.yzx ), step( p.x, c.r ) );
			float d = q.x - min( q.w, q.y );
			float e = 1.0e-10;
			return float3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
		}

		float3 mod2D289( float3 x ) { return x - floor( x * ( 1.0 / 289.0 ) ) * 289.0; }

		float2 mod2D289( float2 x ) { return x - floor( x * ( 1.0 / 289.0 ) ) * 289.0; }

		float3 permute( float3 x ) { return mod2D289( ( ( x * 34.0 ) + 1.0 ) * x ); }

		float snoise( float2 v )
		{
			const float4 C = float4( 0.211324865405187, 0.366025403784439, -0.577350269189626, 0.024390243902439 );
			float2 i = floor( v + dot( v, C.yy ) );
			float2 x0 = v - i + dot( i, C.xx );
			float2 i1;
			i1 = ( x0.x > x0.y ) ? float2( 1.0, 0.0 ) : float2( 0.0, 1.0 );
			float4 x12 = x0.xyxy + C.xxzz;
			x12.xy -= i1;
			i = mod2D289( i );
			float3 p = permute( permute( i.y + float3( 0.0, i1.y, 1.0 ) ) + i.x + float3( 0.0, i1.x, 1.0 ) );
			float3 m = max( 0.5 - float3( dot( x0, x0 ), dot( x12.xy, x12.xy ), dot( x12.zw, x12.zw ) ), 0.0 );
			m = m * m;
			m = m * m;
			float3 x = 2.0 * frac( p * C.www ) - 1.0;
			float3 h = abs( x ) - 0.5;
			float3 ox = floor( x + 0.5 );
			float3 a0 = x - ox;
			m *= 1.79284291400159 - 0.85373472095314 * ( a0 * a0 + h * h );
			float3 g;
			g.x = a0.x * x0.x + h.x * x0.y;
			g.yz = a0.yz * x12.xz + h.yz * x12.yw;
			return 130.0 * dot( m, g );
		}


		inline half4 LightingStandardCustomLighting( inout SurfaceOutputCustomLightingCustom s, half3 viewDir, UnityGI gi )
		{
			UnityGIInput data = s.GIData;
			Input i = s.SurfInput;
			half4 c = 0;
			#ifdef UNITY_PASS_FORWARDBASE
			float ase_lightAtten = data.atten;
			if( _LightColor0.a == 0)
			ase_lightAtten = 0;
			#else
			float3 ase_lightAttenRGB = gi.light.color / ( ( _LightColor0.rgb ) + 0.000001 );
			float ase_lightAtten = max( max( ase_lightAttenRGB.r, ase_lightAttenRGB.g ), ase_lightAttenRGB.b );
			#endif
			#if defined(HANDLE_SHADOWS_BLENDING_IN_GI)
			half bakedAtten = UnitySampleBakedOcclusion(data.lightmapUV.xy, data.worldPos);
			float zDist = dot(_WorldSpaceCameraPos - data.worldPos, UNITY_MATRIX_V[2].xyz);
			float fadeDist = UnityComputeShadowFadeDistance(data.worldPos, zDist);
			ase_lightAtten = UnityMixRealtimeAndBakedShadows(data.atten, bakedAtten, UnityComputeShadowFade(fadeDist));
			#endif
			float _Contrast_Instance = UNITY_ACCESS_INSTANCED_PROP(_Contrast_arr, _Contrast);
			float Contrast439 = ( Global_Contrast * _Contrast_Instance );
			float _HueShift_Instance = UNITY_ACCESS_INSTANCED_PROP(_HueShift_arr, _HueShift);
			float HueShift288 = _HueShift_Instance;
			float3 ase_worldPos = i.worldPos;
			float2 appendResult1015 = (float2(ase_worldPos.x , ase_worldPos.z));
			float2 uv_TexCoord1018 = i.uv_texcoord + appendResult1015;
			float simplePerlin2D1019 = snoise( uv_TexCoord1018*_Color1NoiseScale );
			simplePerlin2D1019 = simplePerlin2D1019*0.5 + 0.5;
			float clampResult1028 = clamp( simplePerlin2D1019 , _MinMaxColor1Noise.x , _MinMaxColor1Noise.y );
			float4 lerpResult1030 = lerp( _Color1 , _Color2 , clampResult1028);
			float2 appendResult1022 = (float2(ase_worldPos.x , ase_worldPos.z));
			#ifdef _WORLDSPACE_ON
				float2 staticSwitch1027 = appendResult1022;
			#else
				float2 staticSwitch1027 = i.uv_texcoord;
			#endif
			float2 temp_output_67_0_g557 = staticSwitch1027;
			float cos61_g557 = cos( radians( 90.0 ) );
			float sin61_g557 = sin( radians( 90.0 ) );
			float2 rotator61_g557 = mul( temp_output_67_0_g557 - float2( 0.5,0.5 ) , float2x2( cos61_g557 , -sin61_g557 , sin61_g557 , cos61_g557 )) + float2( 0.5,0.5 );
			float2 break9_g557 = ( _TilingRatio * _Tiling );
			float2 break49_g557 = _Offset.xy;
			float temp_output_12_0_g558 = sin( ( 6.28318548202515 * ( ( rotator61_g557 * break9_g557.x ).x + break49_g557.x ) ) );
			float temp_output_12_0_g559 = sin( ( 6.28318548202515 * ( ( temp_output_67_0_g557 * break9_g557.y ).x + break49_g557.y ) ) );
			float4 lerpResult1033 = lerp( lerpResult1030 , _Color2 , fmod( ( ( ceil( max( temp_output_12_0_g558 , 0.0 ) ) * 1.0 ) + ( ceil( max( temp_output_12_0_g559 , 0.0 ) ) * 1.0 ) ) , 2.0 ));
			float3 hsvTorgb2_g560 = RGBToHSV( lerpResult1033.rgb );
			float3 hsvTorgb3_g560 = HSVToRGB( float3(( _HueShift1 + hsvTorgb2_g560.x ),hsvTorgb2_g560.y,hsvTorgb2_g560.z) );
			float3 ase_vertex3Pos = mul( unity_WorldToObject, float4( i.worldPos , 1 ) );
			float lerpResult1042 = lerp( 0.0 , 1.0 , ( ase_vertex3Pos.y + _EdgeOffset ));
			float smoothstepResult1046 = smoothstep( 0.99 , 1.0 , lerpResult1042);
			float4 lerpResult1047 = lerp( _EdgeColor , ( _OverlayColor * float4( hsvTorgb3_g560 , 0.0 ) ) , smoothstepResult1046);
			float lerpResult1052 = lerp( 0.0 , 1.0 , ( ase_vertex3Pos.y + _FoamOffset ));
			float smoothstepResult1051 = smoothstep( 0.5 , 1.0 , lerpResult1052);
			float4 lerpResult1054 = lerp( _FoamColor , lerpResult1047 , smoothstepResult1051);
			float4 Color183 = lerpResult1054;
			float3 hsvTorgb2_g561 = RGBToHSV( ( _OverlayColor * _ShadowColor1 ).rgb );
			float3 hsvTorgb3_g561 = HSVToRGB( float3(( _HueShift1 + hsvTorgb2_g561.x ),hsvTorgb2_g561.y,hsvTorgb2_g561.z) );
			float3 ShadowColor85 = hsvTorgb3_g561;
			float _RampThreshold_Instance = UNITY_ACCESS_INSTANCED_PROP(_RampThreshold_arr, _RampThreshold);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch403 = Global_RampThreshold;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch403 = _RampThreshold_Instance;
			#else
				float staticSwitch403 = Global_RampThreshold;
			#endif
			float RampThreshold316 = staticSwitch403;
			#if defined(LIGHTMAP_ON) && UNITY_VERSION < 560 //aseld
			float3 ase_worldlightDir = 0;
			#else //aseld
			float3 ase_worldlightDir = Unity_SafeNormalize( UnityWorldSpaceLightDir( ase_worldPos ) );
			#endif //aseld
			float3 ase_worldNormal = i.worldNormal;
			float3 ase_normWorldNormal = normalize( ase_worldNormal );
			float dotResult2_g564 = dot( ase_worldlightDir , ase_normWorldNormal );
			float temp_output_21_0_g564 = ( RampThreshold316 + dotResult2_g564 );
			float clampResult19_g564 = clamp( temp_output_21_0_g564 , 0.0 , 1.0 );
			float saferPower20_g564 = abs( clampResult19_g564 );
			float _RampSmooth_Instance = UNITY_ACCESS_INSTANCED_PROP(_RampSmooth_arr, _RampSmooth);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch404 = Global_RampSmooth;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch404 = _RampSmooth_Instance;
			#else
				float staticSwitch404 = Global_RampSmooth;
			#endif
			float RampSmooth315 = staticSwitch404;
			float _CastedShadowIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_CastedShadowIntensity_arr, _CastedShadowIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch409 = Global_CastedShadowIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch409 = _CastedShadowIntensity_Instance;
			#else
				float staticSwitch409 = Global_CastedShadowIntensity;
			#endif
			float ExtraShadowIntensity313 = staticSwitch409;
			float temp_output_122_0_g562 = ExtraShadowIntensity313;
			float lerpResult14_g564 = lerp( 1.0 , ase_lightAtten , temp_output_122_0_g562);
			#if defined(LIGHTMAP_ON) && ( UNITY_VERSION < 560 || ( defined(LIGHTMAP_SHADOW_MIXING) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SCREEN) ) )//aselc
			float4 ase_lightColor = 0;
			#else //aselc
			float4 ase_lightColor = _LightColor0;
			#endif //aselc
			float _ShadowIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_ShadowIntensity_arr, _ShadowIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch407 = Global_ShadowIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch407 = _ShadowIntensity_Instance;
			#else
				float staticSwitch407 = Global_ShadowIntensity;
			#endif
			float ShadowAmount314 = staticSwitch407;
			float temp_output_93_0_g562 = ShadowAmount314;
			float4 lerpResult9_g564 = lerp( Color183 , float4( ShadowColor85 , 0.0 ) , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g564 , RampSmooth315 ) ) * ( lerpResult14_g564 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * temp_output_93_0_g562 ));
			float dotResult31_g564 = dot( float3(0,1,0) , ase_normWorldNormal );
			float3 appendResult41_g564 = (float3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			float dotResult49_g564 = dot( float3(0,-1,0) , ase_normWorldNormal );
			float3 appendResult54_g564 = (float3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			float4 Diffuse133_g562 = saturate( ( ( lerpResult9_g564 + float4( ( saturate( ( ( dotResult31_g564 * 0.5 ) + 0.5 ) ) * ( appendResult41_g564 * Global_Sky_Color.a ) ) , 0.0 ) ) + float4( ( saturate( ( ( dotResult49_g564 * 0.5 ) + 0.5 ) ) * ( appendResult54_g564 * Global_Ground_Color.a ) ) , 0.0 ) ) );
			float4 RimColor177_g562 = float4( 1,1,1,0 );
			float3 ase_worldViewDir = normalize( UnityWorldSpaceViewDir( ase_worldPos ) );
			float _RimThreshold_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimThreshold_arr, _RimThreshold);
			float RimScale309 = _RimThreshold_Instance;
			float Shadows134_g562 = temp_output_21_0_g564;
			float _RimShadowOffset_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowOffset_arr, _RimShadowOffset);
			float RimShadowOffset754 = _RimShadowOffset_Instance;
			float saferPower37_g563 = abs( min( 0.0 , ( Shadows134_g562 + -RimShadowOffset754 ) ) );
			float _RimShadowPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowPower_arr, _RimShadowPower);
			float RimShadowPower755 = _RimShadowPower_Instance;
			float _RimPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimPower_arr, _RimPower);
			float RimPower752 = _RimPower_Instance;
			float fresnelNdotV6_g563 = dot( ase_worldNormal, ase_worldViewDir );
			float fresnelNode6_g563 = ( 0.0 + ( RimScale309 + ( 1.0 - pow( saferPower37_g563 , RimShadowPower755 ) ) ) * pow( max( 1.0 - fresnelNdotV6_g563 , 0.0001 ), RimPower752 ) );
			float _RimSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimSmoothness_arr, _RimSmoothness);
			float RimSmoothness753 = _RimSmoothness_Instance;
			float lerpResult18_g563 = lerp( step( 0.01 , fresnelNode6_g563 ) , abs( fresnelNode6_g563 ) , RimSmoothness753);
			float ExtraShadowIntensity132_g562 = temp_output_122_0_g562;
			float lerpResult45_g563 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g562);
			float4 Rim157_g562 = ( ( ( lerpResult18_g563 * float4( 1,1,1,1 ) ) * lerpResult45_g563 ) * 1.0 );
			float _RimIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimIntensity_arr, _RimIntensity);
			float RimIntensity756 = _RimIntensity_Instance;
			float RimIntensity178_g562 = RimIntensity756;
			float4 temp_output_162_0_g562 = ( Diffuse133_g562 + ( ( RimColor177_g562 * Rim157_g562 ) * RimIntensity178_g562 ) );
			float4 lerpResult173_g562 = lerp( Diffuse133_g562 , ( ( Diffuse133_g562 * ( 1.0 - Rim157_g562 ) ) + ( Rim157_g562 * RimColor177_g562 ) ) , RimIntensity178_g562);
			float _RimOperationAdd_Blend_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimOperationAdd_Blend_arr, _RimOperationAdd_Blend);
			float RimOperation757 = _RimOperationAdd_Blend_Instance;
			float4 lerpResult167_g562 = lerp( temp_output_162_0_g562 , lerpResult173_g562 , RimOperation757);
			float3 temp_cast_7 = (0.01).xxx;
			float4 appendResult6_g565 = (float4(ase_vertex3Pos.x , ase_vertex3Pos.y , ase_vertex3Pos.z , 1.0));
			float3 worldSpaceViewDir4_g565 = WorldSpaceViewDir( appendResult6_g565 );
			float3 normalizeResult16_g565 = normalize( worldSpaceViewDir4_g565 );
			float dotResult1_g565 = dot( normalizeResult16_g565 , reflect( -ase_worldlightDir , ase_normWorldNormal ) );
			float _SpecularDistance_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularDistance_arr, _SpecularDistance);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch411 = Global_SpecularDistance;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch411 = _SpecularDistance_Instance;
			#else
				float staticSwitch411 = Global_SpecularDistance;
			#endif
			float SpecularDistance312 = staticSwitch411;
			float _SpecularPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularPower_arr, _SpecularPower);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch412 = Global_SpecularPower;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch412 = _SpecularPower_Instance;
			#else
				float staticSwitch412 = Global_SpecularPower;
			#endif
			float SpecularPower311 = staticSwitch412;
			float3 temp_output_27_0_g565 = ( ase_lightColor.rgb * ase_lightColor.a * pow( saturate( ( max( dotResult1_g565 , 0.0 ) + SpecularDistance312 ) ) , SpecularPower311 ) );
			float _SpecularSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularSmoothness_arr, _SpecularSmoothness);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch734 = Global_SpecularSmoothness;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch734 = _SpecularSmoothness_Instance;
			#else
				float staticSwitch734 = Global_SpecularSmoothness;
			#endif
			float SpecularSmoothness735 = staticSwitch734;
			float3 lerpResult30_g565 = lerp( step( temp_cast_7 , temp_output_27_0_g565 ) , temp_output_27_0_g565 , SpecularSmoothness735);
			float _SpecularIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularIntensity_arr, _SpecularIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float staticSwitch413 = Global_SpecularIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float staticSwitch413 = _SpecularIntensity_Instance;
			#else
				float staticSwitch413 = Global_SpecularIntensity;
			#endif
			float SpecularIntensity310 = staticSwitch413;
			float lerpResult35_g565 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g562);
			float ShadowIntensity131_g562 = temp_output_93_0_g562;
			float4 _SpecularColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularColor_arr, _SpecularColor);
			float4 SpecularColor208 = _SpecularColor_Instance;
			float4 Specular144_g562 = saturate( ( float4( ( ( lerpResult30_g565 * SpecularIntensity310 ) * ( lerpResult35_g565 * ( 1.0 - ShadowIntensity131_g562 ) ) ) , 0.0 ) * SpecularColor208 ) );
			float4 BasicShading377 = saturate( ( lerpResult167_g562 + Specular144_g562 ) );
			float4 Shading497 = BasicShading377;
			float3 gammaToLinear452 = GammaToLinearSpace( Shading497.rgb );
			float3 hsvTorgb2_g566 = RGBToHSV( float4( gammaToLinear452 , 0.0 ).rgb );
			float3 hsvTorgb3_g566 = HSVToRGB( float3(( HueShift288 + hsvTorgb2_g566.x ),hsvTorgb2_g566.y,hsvTorgb2_g566.z) );
			float _Brightness_Instance = UNITY_ACCESS_INSTANCED_PROP(_Brightness_arr, _Brightness);
			float Brightness306 = ( Global_Brightness + _Brightness_Instance );
			float4 temp_output_1_0_g568 = saturate( ( ( ( Contrast439 * ( float4( hsvTorgb3_g566 , 0.0 ) + -0.5 ) ) + 0.5 ) + Brightness306 ) );
			float dotResult7_g568 = dot( temp_output_1_0_g568 , float4( float3(0.299,0.587,0.114) , 0.0 ) );
			float4 temp_cast_15 = (dotResult7_g568).xxxx;
			float _Saturation_Instance = UNITY_ACCESS_INSTANCED_PROP(_Saturation_arr, _Saturation);
			float Saturation307 = ( Global_Saturation * _Saturation_Instance );
			float4 lerpResult9_g568 = lerp( temp_cast_15 , temp_output_1_0_g568 , Saturation307);
			float4 temp_output_7_0_g570 = saturate( lerpResult9_g568 );
			float3 linearToGamma3_g570 = LinearToGammaSpace( temp_output_7_0_g570.rgb );
			float _Gamma_Instance = UNITY_ACCESS_INSTANCED_PROP(_Gamma_arr, _Gamma);
			float Gamma459 = ( Global_Gamma * _Gamma_Instance );
			float4 lerpResult1_g570 = lerp( temp_output_7_0_g570 , float4( linearToGamma3_g570 , 0.0 ) , Gamma459);
			c.rgb = saturate( lerpResult1_g570 ).rgb;
			c.a = 1;
			return c;
		}

		inline void LightingStandardCustomLighting_GI( inout SurfaceOutputCustomLightingCustom s, UnityGIInput data, inout UnityGI gi )
		{
			s.GIData = data;
		}

		void surf( Input i , inout SurfaceOutputCustomLightingCustom o )
		{
			o.SurfInput = i;
		}

		ENDCG
		CGPROGRAM
		#pragma surface surf StandardCustomLighting keepalpha fullforwardshadows 

		ENDCG
		Pass
		{
			Name "ShadowCaster"
			Tags{ "LightMode" = "ShadowCaster" }
			ZWrite On
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.0
			#pragma multi_compile_shadowcaster
			#pragma multi_compile UNITY_PASS_SHADOWCASTER
			#pragma skip_variants FOG_LINEAR FOG_EXP FOG_EXP2
			#include "HLSLSupport.cginc"
			#if ( SHADER_API_D3D11 || SHADER_API_GLCORE || SHADER_API_GLES || SHADER_API_GLES3 || SHADER_API_METAL || SHADER_API_VULKAN )
				#define CAN_SKIP_VPOS
			#endif
			#include "UnityCG.cginc"
			#include "Lighting.cginc"
			#include "UnityPBSLighting.cginc"
			struct v2f
			{
				V2F_SHADOW_CASTER;
				float2 customPack1 : TEXCOORD1;
				float3 worldPos : TEXCOORD2;
				float3 worldNormal : TEXCOORD3;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};
			v2f vert( appdata_full v )
			{
				v2f o;
				UNITY_SETUP_INSTANCE_ID( v );
				UNITY_INITIALIZE_OUTPUT( v2f, o );
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO( o );
				UNITY_TRANSFER_INSTANCE_ID( v, o );
				Input customInputData;
				float3 worldPos = mul( unity_ObjectToWorld, v.vertex ).xyz;
				half3 worldNormal = UnityObjectToWorldNormal( v.normal );
				o.worldNormal = worldNormal;
				o.customPack1.xy = customInputData.uv_texcoord;
				o.customPack1.xy = v.texcoord;
				o.worldPos = worldPos;
				TRANSFER_SHADOW_CASTER_NORMALOFFSET( o )
				return o;
			}
			half4 frag( v2f IN
			#if !defined( CAN_SKIP_VPOS )
			, UNITY_VPOS_TYPE vpos : VPOS
			#endif
			) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID( IN );
				Input surfIN;
				UNITY_INITIALIZE_OUTPUT( Input, surfIN );
				surfIN.uv_texcoord = IN.customPack1.xy;
				float3 worldPos = IN.worldPos;
				half3 worldViewDir = normalize( UnityWorldSpaceViewDir( worldPos ) );
				surfIN.worldPos = worldPos;
				surfIN.worldNormal = IN.worldNormal;
				SurfaceOutputCustomLightingCustom o;
				UNITY_INITIALIZE_OUTPUT( SurfaceOutputCustomLightingCustom, o )
				surf( surfIN, o );
				#if defined( CAN_SKIP_VPOS )
				float2 vpos = IN.pos;
				#endif
				SHADOW_CASTER_FRAGMENT( IN )
			}
			ENDCG
		}
	}
	Fallback "Diffuse"
	CustomEditor "PinpinMaterialEditor"
}
/*ASEBEGIN
Version=19105
Node;AmplifyShaderEditor.WorldPosInputsNode;1014;-1123.462,-3431.337;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DynamicAppendNode;1015;-926.8418,-3398.503;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1018;-674.8634,-3481.417;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.WorldPosInputsNode;1016;-786.1036,-2476.676;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;1017;-422.4452,-3392.266;Inherit;False;Property;_Color1NoiseScale;Color1NoiseScale;9;0;Create;True;0;0;0;False;0;False;0;0.25;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.NoiseGeneratorNode;1019;-226.1498,-3500.154;Inherit;True;Simplex2D;True;False;2;0;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector2Node;1020;-28.71482,-3284.466;Inherit;False;Property;_MinMaxColor1Noise;MinMaxColor1Noise;10;0;Create;True;0;0;0;False;0;False;0,1;0,0.5;0;3;FLOAT2;0;FLOAT;1;FLOAT;2
Node;AmplifyShaderEditor.TexCoordVertexDataNode;1021;-929.5889,-2642.911;Inherit;False;0;2;0;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;1022;-589.4839,-2443.841;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.StaticSwitch;1027;-368.5892,-2465.911;Inherit;False;Property;_WorldSpace;World Space;3;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;FLOAT2;0,0;False;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT2;0,0;False;6;FLOAT2;0,0;False;7;FLOAT2;0,0;False;8;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1023;-512.4587,-2179.047;Inherit;False;Property;_Tiling;Tiling;4;0;Create;True;0;0;0;False;0;False;2;0.6;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1024;-526.8279,-2688.106;Inherit;False;Property;_Color2;Color 2;1;0;Create;True;0;0;0;False;0;False;0,0,0,0;1,1,1,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.Vector3Node;1025;-431.7179,-2035.335;Inherit;False;Property;_Offset;Offset;5;0;Create;True;0;0;0;False;0;False;0,0,0;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.ClampOpNode;1028;178.3569,-3374.089;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.Vector2Node;1029;-503.3269,-2308.431;Inherit;False;Property;_TilingRatio;Tiling Ratio;6;0;Create;True;0;0;0;False;0;False;1,1;1,1;0;3;FLOAT2;0;FLOAT;1;FLOAT;2
Node;AmplifyShaderEditor.ColorNode;1026;-376.8719,-3176.437;Inherit;False;Property;_Color1;Color 1;0;0;Create;True;0;0;0;False;2;Header(Checker);Space;False;1,1,1,0;0.9528302,0.9528302,0.9528302,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.LerpOp;1030;130.96,-3091.641;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1031;-92.87099,-2475.784;Inherit;False;Checker;-1;;557;681c53f0323257549af8c785ae934f0e;0;4;67;FLOAT2;0,0;False;47;FLOAT2;0,0;False;4;FLOAT2;1,1;False;42;FLOAT;5;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1035;298.669,-2818.591;Inherit;False;Property;_OverlayColor;OverlayColor;11;0;Create;True;0;0;0;False;0;False;0,0,0,0;1,0,0,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.LerpOp;1033;129.1709,-2586.106;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;330;-3045.963,-4019.513;Inherit;False;1102.857;3847.522;Comment;78;459;307;468;469;465;306;449;439;464;463;288;196;467;462;299;466;287;438;312;311;316;315;753;313;735;752;754;310;309;314;737;403;738;742;741;743;404;739;734;412;407;413;740;411;409;219;748;749;731;405;402;68;414;732;659;744;736;271;406;745;200;300;722;408;214;730;70;624;733;747;410;658;415;746;172;755;757;756;Properties;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;1032;88.07619,-2206.149;Inherit;False;Property;_HueShift1;Hue Shift;8;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1034;-97.85097,-2278.882;Inherit;False;Property;_ShadowColor1;Shadow Color;7;0;Create;True;0;0;0;False;2;Header(Shadow);Space;False;0,0,0,0;0.4514952,0.4361872,0.5471698,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;214;-2984.229,-3406.875;Inherit;False;InstancedProperty;_ShadowIntensity;Shadow Intensity;15;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;733;-2989.371,-2655.221;Inherit;False;Global;Global_SpecularSmoothness;Global_Specular Smoothness;29;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1037;354.5113,-2578.973;Inherit;False;HueShift;-1;;560;7bf085d763c41b347b965962bb17edb3;0;2;1;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1036;202.5083,-2320.923;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;414;-2974.354,-2842.863;Inherit;False;Global;Global_SpecularPower;Global_SpecularPower;10;0;Create;True;0;0;0;False;0;False;8;0;1;256;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;304;-1890.666,-2981.206;Inherit;False;748.2096;1110.262;Comment;2;208;207;Colors;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;300;-2975.105,-3190.381;Inherit;False;InstancedProperty;_CastedShadowIntensity;Casted Shadow Intensity;14;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;70;-2986.96,-2361.789;Inherit;False;InstancedProperty;_SpecularIntensity;Specular Intensity;20;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0.3;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;402;-2980.906,-3952.046;Inherit;False;Global;Global_RampThreshold;Global_RampThreshold;18;0;Create;True;0;0;0;False;0;False;0;-0.021;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;410;-2970.803,-3062.096;Inherit;False;Global;Global_SpecularDistance;Global_SpecularDistance;9;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;172;-2981.657,-3868.512;Inherit;False;InstancedProperty;_RampThreshold;Ramp Threshold;12;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;68;-2975.744,-2750.702;Inherit;False;InstancedProperty;_SpecularPower;Specular Power;18;0;Create;True;0;0;0;False;3;PowerSlider(8.0);ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;8;8;1;256;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;624;-2988.501,-2555.169;Inherit;False;InstancedProperty;_SpecularSmoothness;Specular Smoothness;19;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;415;-2982.354,-2449.863;Inherit;False;Global;Global_SpecularIntensity;Global_SpecularIntensity;11;0;Create;True;0;0;0;False;0;False;0.3;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;219;-2968.287,-2957.159;Inherit;False;InstancedProperty;_SpecularDistance;Specular Distance;17;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;406;-2985.704,-3516.158;Inherit;False;Global;Global_ShadowIntensity;Global_ShadowIntensity;7;0;Create;True;0;0;0;False;0;False;1;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;408;-2970.704,-3288.158;Inherit;False;Global;Global_CastedShadowIntensity;Global_CastedShadowIntensity;6;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic, Lite);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;405;-2984.748,-3738.878;Inherit;False;Global;Global_RampSmooth;Global_RampSmooth;5;0;Create;True;0;0;0;False;0;False;1;1.198;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;200;-2980.617,-3631.971;Inherit;False;InstancedProperty;_RampSmooth;Ramp Smooth;13;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;659;-2993.569,-1336.37;Inherit;False;InstancedProperty;_RimIntensity;Rim Intensity;27;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1038;538.6689,-2746.591;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT3;0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;730;-2993.753,-1159.532;Inherit;False;InstancedProperty;_RimOperationAdd_Blend;Rim Operation Add_Blend;21;1;[Enum];Create;True;0;2;Additive;0;Blend;1;0;False;1;ShowIf(Advanced, Basic);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;412;-2607.802,-2818.195;Inherit;False;Property;_Keyword0;Keyword 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;731;-2983.753,-1685.533;Inherit;False;InstancedProperty;_RimShadowOffset;Rim Shadow Offset;25;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;404;-2613.748,-3681.878;Inherit;False;Property;_Keyword0;Keyword 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;403;-2599.438,-3931.949;Inherit;False;Property;_GlobalSettings;GlobalSettings;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;2;Default;Override;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;732;-2991.753,-1511.532;Inherit;False;InstancedProperty;_RimShadowPower;Rim Shadow Power;26;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0.4048279;1;0.001;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;734;-2619.371,-2632.221;Inherit;False;Property;_Keyword0;Keyword 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;407;-2610.704,-3486.158;Inherit;False;Property;_Keyword0;Keyword 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;722;-2997.298,-2014.444;Inherit;False;InstancedProperty;_RimPower;Rim Power;23;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;1;5;0.01;10;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;271;-2991.965,-2181.752;Inherit;False;InstancedProperty;_RimThreshold;Rim Threshold;22;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;1;1;-1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;207;-1864.789,-2277.388;Inherit;False;InstancedProperty;_SpecularColor;Specular Color;16;0;Create;True;0;0;0;False;3;Header(Specular);Space;ShowIf(Advanced, Basic);False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;658;-2990.569,-1846.37;Inherit;False;InstancedProperty;_RimSmoothness;Rim Smoothness;24;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;411;-2602.201,-3037.896;Inherit;False;Property;_Keyword0;Keyword 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;409;-2614,-3253.158;Inherit;False;Property;_Keyword0;Keyword 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;413;-2612.768,-2440.44;Inherit;False;Property;_Keyword0;Keyword 0;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1039;406.1793,-2278.548;Inherit;False;HueShift;-1;;561;7bf085d763c41b347b965962bb17edb3;0;2;1;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;85;631.192,-2235.223;Inherit;False;ShadowColor;-1;True;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;313;-2327.031,-3250.995;Inherit;False;ExtraShadowIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;208;-1584.615,-2246.417;Inherit;False;SpecularColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;316;-2309.631,-3919.835;Inherit;False;RampThreshold;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;755;-2342.769,-1573.654;Inherit;False;RimShadowPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;366;-1732.205,73.71848;Inherit;False;1184.746;1609.385;;20;377;652;359;353;351;352;357;356;350;355;354;358;758;760;761;762;763;764;765;1011;Basic Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;753;-2324.534,-1893.564;Inherit;False;RimSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;756;-2333.769,-1389.654;Inherit;False;RimIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;314;-2313.448,-3484.045;Inherit;False;ShadowAmount;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;757;-2342.768,-1205.653;Inherit;False;RimOperation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;754;-2327.534,-1736.564;Inherit;False;RimShadowOffset;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;315;-2312.938,-3687.069;Inherit;False;RampSmooth;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;752;-2296.534,-2048.564;Inherit;False;RimPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;735;-2322.371,-2631.221;Inherit;False;SpecularSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;309;-2326.317,-2263.604;Inherit;False;RimScale;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;312;-2317.308,-3018.945;Inherit;False;SpecularDistance;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;310;-2316.473,-2439.094;Inherit;False;SpecularIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;311;-2311.14,-2823.754;Inherit;False;SpecularPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;762;-1672.724,1331.232;Inherit;False;754;RimShadowOffset;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;358;-1641.205,758.2816;Inherit;False;311;SpecularPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;357;-1658.205,683.2816;Inherit;False;312;SpecularDistance;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;352;-1645.205,298.2815;Inherit;False;316;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;761;-1662.724,1248.232;Inherit;False;753;RimSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;758;-1673.724,842.232;Inherit;False;735;SpecularSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;355;-1682.205,532.2818;Inherit;False;313;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;350;-1613.667,123.7184;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;764;-1644.724,1495.232;Inherit;False;756;RimIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;652;-1632.684,1081.213;Inherit;False;309;RimScale;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;354;-1654.205,450.2816;Inherit;False;314;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;763;-1669.724,1412.232;Inherit;False;755;RimShadowPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;353;-1636.205,376.2817;Inherit;False;315;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;760;-1630.724,1167.232;Inherit;False;752;RimPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;765;-1646.724,1577.232;Inherit;False;757;RimOperation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;351;-1636.773,211.9893;Inherit;False;85;ShadowColor;1;0;OBJECT;;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;359;-1665.205,917.2822;Inherit;False;310;SpecularIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;356;-1639.88,604.8593;Inherit;False;208;SpecularColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1011;-1221.628,569.6696;Inherit;False;CustomLighting;-1;;562;6ebff8702ed09a04ca8e87b513c2bed4;0;19;36;COLOR;1,1,1,0;False;44;COLOR;0,0,0,0;False;53;FLOAT;0;False;84;FLOAT;1;False;93;FLOAT;1;False;122;FLOAT;0;False;136;COLOR;1,1,1,0;False;138;FLOAT;0;False;137;FLOAT;8;False;140;FLOAT;0;False;141;FLOAT;0.2;False;146;COLOR;1,1,1,0;False;147;FLOAT;1;False;148;FLOAT;5;False;149;FLOAT;0;False;155;FLOAT;0;False;156;FLOAT;1;False;150;FLOAT;0.2;False;161;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;457;-1898.331,-1514.137;Inherit;False;2552.716;573.7571;Comment;13;456;460;447;445;442;437;440;452;443;497;381;379;878;Color Correction;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;377;-781.4357,679.6409;Inherit;False;BasicShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;462;-3003.604,-1048.761;Inherit;False;Global;Global_Contrast;Global_Contrast;16;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;438;-3000.311,-958.5049;Inherit;False;InstancedProperty;_Contrast;Contrast;28;0;Create;True;0;0;0;False;2;Header(Color Correction);Space;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;299;-2999.988,-760.6719;Inherit;False;InstancedProperty;_Brightness;Brightness;29;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;381;-1880.331,-1473.36;Inherit;False;377;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;287;-3003.097,-299.7239;Inherit;False;InstancedProperty;_HueShift;Hue Shift;32;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;466;-3000.656,-845.6559;Inherit;False;Global;Global_Brightness;Global_Brightness;17;0;Create;True;0;0;0;False;0;False;1;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;467;-2997.656,-671.6559;Inherit;False;Global;Global_Saturation;Global_Saturation;18;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;288;-2685.406,-302.1599;Inherit;False;HueShift;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;463;-2621.604,-1006.761;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;464;-2614.604,-818.7599;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;196;-2999.277,-592.5679;Inherit;False;InstancedProperty;_Saturation;Saturation;30;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;497;-1226.811,-1338.383;Inherit;False;Shading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;469;-3001.656,-500.6559;Inherit;False;Global;Global_Gamma;Global_Gamma;19;0;Create;True;0;0;0;False;0;False;0;1;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;443;-996.5167,-1205.705;Inherit;False;288;HueShift;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GammaToLinearNode;452;-968.6266,-1323.706;Inherit;False;0;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;465;-2608.604,-655.7609;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;439;-2367.51,-989.3048;Inherit;False;Contrast;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;449;-3002.768,-415.6998;Inherit;False;InstancedProperty;_Gamma;Gamma;31;0;Create;True;0;0;0;False;0;False;1;1;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;306;-2364.944,-823.1309;Inherit;False;Brightness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;437;-590.6252,-1116.826;Inherit;False;306;Brightness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;468;-2599.656,-462.6549;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;307;-2366.944,-665.1309;Inherit;False;Saturation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;440;-581.9672,-1207.848;Inherit;False;439;Contrast;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;442;-723.627,-1291.227;Inherit;False;HueShift;-1;;566;7bf085d763c41b347b965962bb17edb3;0;2;1;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FunctionNode;878;-318.3089,-1287.239;Inherit;False;ContrastAndBrightness;-1;;567;724e85c55bc653742b4bde12565a05c1;0;3;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;6;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;459;-2376.982,-470.1268;Inherit;False;Gamma;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;445;-225.3336,-1154.137;Inherit;False;307;Saturation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;348;-2999.116,66.81888;Inherit;False;1191.992;762.0909;Comment;8;376;338;337;336;335;334;333;991;Lite Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.FunctionNode;447;21.29645,-1267.239;Inherit;False;SaturateColor;-1;;568;e43b9161afcb39847ad151c18bc15089;0;2;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;460;62.63245,-1153.463;Inherit;False;459;Gamma;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;749;-3006.985,-1247.404;Inherit;False;Global;Global_RimOperationAdd_Blend;Global_Rim Operation Add_Blend;41;1;[IntRange];Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;333;-2853.377,183.1189;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;338;-2917.915,591.6817;Inherit;False;313;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;379;-1875.331,-1383.36;Inherit;False;376;LiteShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;335;-2880.915,357.6816;Inherit;False;316;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;336;-2871.915,435.6817;Inherit;False;315;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;334;-2863.483,272.3896;Inherit;False;85;ShadowColor;1;0;OBJECT;;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StaticSwitch;737;-2618.769,-2250.923;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;991;-2527.985,300.5936;Inherit;False;Diffuse;-1;;569;73ca03b702fa91b46929c8e4029eac0f;0;6;3;COLOR;1,1,1,0;False;4;COLOR;0,0,0,0;False;17;FLOAT;0;False;18;FLOAT;1;False;10;FLOAT;1;False;15;FLOAT;1;False;2;COLOR;0;FLOAT;25
Node;AmplifyShaderEditor.StaticSwitch;740;-2626.749,-1747.011;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;747;-2990.621,-1599.644;Inherit;False;Global;Global_RimShadowPower;Global_Rim Shadow Power;43;0;Create;True;0;0;0;False;0;False;1;0;0.001;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;337;-2889.915,509.6816;Inherit;False;314;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;741;-2634.749,-1573.01;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;743;-2629.749,-1195.009;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;746;-2989.621,-1762.645;Inherit;False;Global;Global_RimShadowOffset;Global_Rim Shadow Offset;42;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;456;341.7003,-1266.092;Inherit;False;GammaCorrection;-1;;570;2496b24f9fa761046bab208002f25f7b;0;2;7;COLOR;0,0,0,0;False;5;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;738;-2618.769,-2061.923;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;744;-2997.621,-2098.645;Inherit;False;Global;Global_RimPower;Global_Rim Power;33;0;Create;True;0;0;0;False;0;False;5;0;0.01;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;748;-2996.385,-1422.44;Inherit;False;Global;Global_RimIntensity;Global_Rim Intensity;35;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;742;-2633.927,-1398.046;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;739;-2625.749,-1908.011;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;736;-2990.769,-2271.923;Inherit;False;Global;Global_RimThreshold;Global_Rim Threshold;32;0;Create;True;0;0;0;False;0;False;1;0;-1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;376;-2127.278,301.3831;Inherit;False;LiteShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;745;-2994.621,-1928.645;Inherit;False;Global;Global_RimSmoothness;Global_Rim Smoothness;34;0;Create;True;0;0;0;False;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;1004;680.6282,-1523.955;Float;False;True;-1;2;PinpinMaterialEditor;0;0;CustomLighting;Pinpin/CustomLighting/Checker;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1044;802.8243,-2519.484;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PosVertexDataNode;1041;602.4257,-2615.983;Inherit;False;0;0;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SmoothstepOpNode;1046;1145.94,-2632.676;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0.99;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1042;931.8243,-2622.484;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;1;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1043;626.7031,-2451.189;Inherit;False;Property;_EdgeOffset;EdgeOffset;33;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1049;1119.763,-2244.715;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PosVertexDataNode;1050;919.3646,-2341.214;Inherit;False;0;0;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.LerpOp;1052;1248.763,-2347.715;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;1;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;183;2706.374,-2788.077;Inherit;False;Color;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;1047;1377.831,-2790.708;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;1,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1053;943.642,-2176.42;Inherit;False;Property;_FoamOffset;FoamOffset;34;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1054;1928.797,-2785.653;Inherit;True;3;0;COLOR;1,1,1,1;False;1;COLOR;1,1,1,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;1048;1009.438,-3011.047;Inherit;False;Property;_EdgeColor;EdgeColor;35;0;Create;True;0;0;0;False;0;False;1,1,1,1;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;1055;1589.785,-2992.103;Inherit;False;Property;_FoamColor;FoamColor;36;0;Create;True;0;0;0;False;0;False;1,1,1,1;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SmoothstepOpNode;1051;1462.879,-2357.907;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0.5;False;2;FLOAT;1;False;1;FLOAT;0
WireConnection;1015;0;1014;1
WireConnection;1015;1;1014;3
WireConnection;1018;1;1015;0
WireConnection;1019;0;1018;0
WireConnection;1019;1;1017;0
WireConnection;1022;0;1016;1
WireConnection;1022;1;1016;3
WireConnection;1027;1;1021;0
WireConnection;1027;0;1022;0
WireConnection;1028;0;1019;0
WireConnection;1028;1;1020;1
WireConnection;1028;2;1020;2
WireConnection;1030;0;1026;0
WireConnection;1030;1;1024;0
WireConnection;1030;2;1028;0
WireConnection;1031;67;1027;0
WireConnection;1031;47;1025;0
WireConnection;1031;4;1029;0
WireConnection;1031;42;1023;0
WireConnection;1033;0;1030;0
WireConnection;1033;1;1024;0
WireConnection;1033;2;1031;0
WireConnection;1037;1;1033;0
WireConnection;1037;5;1032;0
WireConnection;1036;0;1035;0
WireConnection;1036;1;1034;0
WireConnection;1038;0;1035;0
WireConnection;1038;1;1037;0
WireConnection;412;1;414;0
WireConnection;412;0;68;0
WireConnection;404;1;405;0
WireConnection;404;0;200;0
WireConnection;403;1;402;0
WireConnection;403;0;172;0
WireConnection;734;1;733;0
WireConnection;734;0;624;0
WireConnection;407;1;406;0
WireConnection;407;0;214;0
WireConnection;411;1;410;0
WireConnection;411;0;219;0
WireConnection;409;1;408;0
WireConnection;409;0;300;0
WireConnection;413;1;415;0
WireConnection;413;0;70;0
WireConnection;1039;1;1036;0
WireConnection;1039;5;1032;0
WireConnection;85;0;1039;0
WireConnection;313;0;409;0
WireConnection;208;0;207;0
WireConnection;316;0;403;0
WireConnection;755;0;732;0
WireConnection;753;0;658;0
WireConnection;756;0;659;0
WireConnection;314;0;407;0
WireConnection;757;0;730;0
WireConnection;754;0;731;0
WireConnection;315;0;404;0
WireConnection;752;0;722;0
WireConnection;735;0;734;0
WireConnection;309;0;271;0
WireConnection;312;0;411;0
WireConnection;310;0;413;0
WireConnection;311;0;412;0
WireConnection;1011;36;350;0
WireConnection;1011;44;351;0
WireConnection;1011;53;352;0
WireConnection;1011;84;353;0
WireConnection;1011;93;354;0
WireConnection;1011;122;355;0
WireConnection;1011;136;356;0
WireConnection;1011;138;357;0
WireConnection;1011;137;358;0
WireConnection;1011;140;758;0
WireConnection;1011;141;359;0
WireConnection;1011;147;652;0
WireConnection;1011;148;760;0
WireConnection;1011;149;761;0
WireConnection;1011;155;762;0
WireConnection;1011;156;763;0
WireConnection;1011;150;764;0
WireConnection;1011;161;765;0
WireConnection;377;0;1011;0
WireConnection;288;0;287;0
WireConnection;463;0;462;0
WireConnection;463;1;438;0
WireConnection;464;0;466;0
WireConnection;464;1;299;0
WireConnection;497;0;381;0
WireConnection;452;0;497;0
WireConnection;465;0;467;0
WireConnection;465;1;196;0
WireConnection;439;0;463;0
WireConnection;306;0;464;0
WireConnection;468;0;469;0
WireConnection;468;1;449;0
WireConnection;307;0;465;0
WireConnection;442;1;452;0
WireConnection;442;5;443;0
WireConnection;878;1;442;0
WireConnection;878;2;440;0
WireConnection;878;6;437;0
WireConnection;459;0;468;0
WireConnection;447;1;878;0
WireConnection;447;2;445;0
WireConnection;737;1;736;0
WireConnection;737;0;271;0
WireConnection;991;3;333;0
WireConnection;991;4;334;0
WireConnection;991;17;335;0
WireConnection;991;18;336;0
WireConnection;991;10;337;0
WireConnection;991;15;338;0
WireConnection;740;1;746;0
WireConnection;740;0;731;0
WireConnection;741;1;747;0
WireConnection;741;0;732;0
WireConnection;743;1;749;0
WireConnection;743;0;730;0
WireConnection;456;7;447;0
WireConnection;456;5;460;0
WireConnection;738;1;744;0
WireConnection;738;0;722;0
WireConnection;742;1;748;0
WireConnection;742;0;659;0
WireConnection;739;1;745;0
WireConnection;739;0;658;0
WireConnection;376;0;991;0
WireConnection;1004;13;456;0
WireConnection;1044;0;1041;2
WireConnection;1044;1;1043;0
WireConnection;1046;0;1042;0
WireConnection;1042;2;1044;0
WireConnection;1049;0;1050;2
WireConnection;1049;1;1053;0
WireConnection;1052;2;1049;0
WireConnection;183;0;1054;0
WireConnection;1047;0;1048;0
WireConnection;1047;1;1038;0
WireConnection;1047;2;1046;0
WireConnection;1054;0;1055;0
WireConnection;1054;1;1047;0
WireConnection;1054;2;1051;0
WireConnection;1051;0;1052;0
ASEEND*/
//CHKSM=2784A1DBA8D6893909447420C7E49CC3F575F124