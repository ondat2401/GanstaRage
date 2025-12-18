// Upgrade NOTE: upgraded instancing buffer 'PinpinCustomLightingTransparentDS' to new syntax.

// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/CustomLighting/TransparentDS"
{
	Properties
	{
		[Header(Main)][Space][KeywordEnum(Basic,Lite,Unlit)] _Shading("Shading", Float) = 0
		[KeywordEnum(Default,Override)] _GlobalSettings("GlobalSettings", Float) = 0
		[NoScaleOffset]_MainTex("MainTex", 2D) = "white" {}
		[Header(Color)][Space]_Color("Color", Color) = (1,1,1,1)
		_Opacity("Opacity", Range( 0 , 1)) = 1
		[Header(Shadow)][Space][ShowIf(Advanced, Basic, Lite)]_ShadowColor("Shadow Color", Color) = (0,0,0,0)
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampThreshold("Ramp Threshold", Range( -1 , 1)) = 0
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampSmooth("Ramp Smooth", Range( 0.01 , 2)) = 1
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_CastedShadowIntensity("Casted Shadow Intensity", Range( 0 , 1)) = 1
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_ShadowIntensity("Shadow Intensity", Range( 0 , 1)) = 1
		[Header(Specular)][Space][ShowIf(Advanced, Basic)]_SpecularColor("Specular Color", Color) = (1,1,1,1)
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularDistance("Specular Distance", Range( -1 , 1)) = 0
		[PowerSlider(8.0)][ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularPower("Specular Power", Range( 1 , 256)) = 8
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularSmoothness("Specular Smoothness", Range( 0 , 1)) = 0
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_SpecularIntensity("Specular Intensity", Range( 0 , 1)) = 0.3
		[Header(Rim)][Space][ShowIf(Advanced, Basic)]_RimColor("Rim Color", Color) = (0.5518868,1,0.9771387,1)
		[Enum(Additive,0,Blend,1)][ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_RimOperationAdd_Blend("Rim Operation Add_Blend", Range( 0 , 1)) = 0
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_RimThreshold("Rim Threshold", Range( -1 , 2)) = 1
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_RimPower("Rim Power", Range( 0.01 , 5)) = 5
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_RimSmoothness("Rim Smoothness", Range( 0 , 1)) = 1
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_RimShadowOffset("Rim Shadow Offset", Range( -1 , 1)) = 0
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_RimShadowPower("Rim Shadow Power", Range( 0.001 , 1)) = 1
		[ShowIf(Advanced, Basic)][ShowOnlyIf(Override)]_RimIntensity("Rim Intensity", Range( 0 , 1)) = 0
		[Header(Color Correction)][Space]_Contrast("Contrast", Range( 0 , 2)) = 1
		_Brightness("Brightness", Range( -1 , 1)) = 0
		_Saturation("Saturation", Range( 0 , 2)) = 1
		_Gamma("Gamma", Range( -1 , 3)) = 1
		_HueShift("Hue Shift", Range( 0 , 1)) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Transparent"  "Queue" = "Transparent+0" "IgnoreProjector" = "True" }
		Cull Off
		CGINCLUDE
		#include "UnityPBSLighting.cginc"
		#include "UnityCG.cginc"
		#include "UnityShaderVariables.cginc"
		#include "Lighting.cginc"
		#pragma target 3.0
		#pragma multi_compile_instancing
		#pragma shader_feature_local _SHADING_BASIC _SHADING_LITE _SHADING_UNLIT
		#pragma shader_feature_local _GLOBALSETTINGS_DEFAULT _GLOBALSETTINGS_OVERRIDE
		struct Input
		{
			float2 uv_texcoord;
			float3 worldPos;
			half3 worldNormal;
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

		uniform sampler2D _MainTex;
		uniform half Global_Contrast;
		uniform half Global_RampThreshold;
		uniform half Global_RampSmooth;
		uniform half Global_CastedShadowIntensity;
		uniform half Global_ShadowIntensity;
		uniform half4 Global_Sky_Color;
		uniform half4 Global_Ground_Color;
		uniform half Global_RimThreshold;
		uniform half Global_RimShadowOffset;
		uniform half Global_RimShadowPower;
		uniform half Global_RimPower;
		uniform half Global_RimSmoothness;
		uniform half Global_RimIntensity;
		uniform half Global_RimOperationAdd_Blend;
		uniform half Global_SpecularDistance;
		uniform half Global_SpecularPower;
		uniform half Global_SpecularSmoothness;
		uniform half Global_SpecularIntensity;
		uniform half Global_Brightness;
		uniform half Global_Saturation;
		uniform half Global_Gamma;

		UNITY_INSTANCING_BUFFER_START(PinpinCustomLightingTransparentDS)
			UNITY_DEFINE_INSTANCED_PROP(half4, _SpecularColor)
#define _SpecularColor_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half4, _Color)
#define _Color_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half4, _ShadowColor)
#define _ShadowColor_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half4, _RimColor)
#define _RimColor_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _Opacity)
#define _Opacity_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _Brightness)
#define _Brightness_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularIntensity)
#define _SpecularIntensity_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularSmoothness)
#define _SpecularSmoothness_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularPower)
#define _SpecularPower_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularDistance)
#define _SpecularDistance_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RimOperationAdd_Blend)
#define _RimOperationAdd_Blend_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RimIntensity)
#define _RimIntensity_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RimSmoothness)
#define _RimSmoothness_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RimShadowPower)
#define _RimShadowPower_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _Saturation)
#define _Saturation_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RimShadowOffset)
#define _RimShadowOffset_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RimThreshold)
#define _RimThreshold_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _ShadowIntensity)
#define _ShadowIntensity_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _CastedShadowIntensity)
#define _CastedShadowIntensity_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RampSmooth)
#define _RampSmooth_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RampThreshold)
#define _RampThreshold_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _HueShift)
#define _HueShift_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _Contrast)
#define _Contrast_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _RimPower)
#define _RimPower_arr PinpinCustomLightingTransparentDS
			UNITY_DEFINE_INSTANCED_PROP(half, _Gamma)
#define _Gamma_arr PinpinCustomLightingTransparentDS
		UNITY_INSTANCING_BUFFER_END(PinpinCustomLightingTransparentDS)


		half3 HSVToRGB( half3 c )
		{
			half4 K = half4( 1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0 );
			half3 p = abs( frac( c.xxx + K.xyz ) * 6.0 - K.www );
			return c.z * lerp( K.xxx, saturate( p - K.xxx ), c.y );
		}


		half3 RGBToHSV(half3 c)
		{
			half4 K = half4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
			half4 p = lerp( half4( c.bg, K.wz ), half4( c.gb, K.xy ), step( c.b, c.g ) );
			half4 q = lerp( half4( p.xyw, c.r ), half4( c.r, p.yzx ), step( p.x, c.r ) );
			half d = q.x - min( q.w, q.y );
			half e = 1.0e-10;
			return half3( abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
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
			float2 uv_MainTex1007 = i.uv_texcoord;
			half4 tex2DNode1007 = tex2D( _MainTex, uv_MainTex1007 );
			half _Opacity_Instance = UNITY_ACCESS_INSTANCED_PROP(_Opacity_arr, _Opacity);
			half Opacity1011 = ( tex2DNode1007.a * _Opacity_Instance );
			half _Contrast_Instance = UNITY_ACCESS_INSTANCED_PROP(_Contrast_arr, _Contrast);
			half Contrast439 = ( Global_Contrast * _Contrast_Instance );
			half _HueShift_Instance = UNITY_ACCESS_INSTANCED_PROP(_HueShift_arr, _HueShift);
			half HueShift288 = _HueShift_Instance;
			half4 MainTexture1008 = tex2DNode1007;
			half4 _Color_Instance = UNITY_ACCESS_INSTANCED_PROP(_Color_arr, _Color);
			half4 Color183 = ( MainTexture1008 * _Color_Instance );
			half4 _ShadowColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_ShadowColor_arr, _ShadowColor);
			half4 ShadowColor85 = _ShadowColor_Instance;
			half _RampThreshold_Instance = UNITY_ACCESS_INSTANCED_PROP(_RampThreshold_arr, _RampThreshold);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch403 = Global_RampThreshold;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch403 = _RampThreshold_Instance;
			#else
				half staticSwitch403 = Global_RampThreshold;
			#endif
			half RampThreshold316 = staticSwitch403;
			float3 ase_worldPos = i.worldPos;
			#if defined(LIGHTMAP_ON) && UNITY_VERSION < 560 //aseld
			half3 ase_worldlightDir = 0;
			#else //aseld
			half3 ase_worldlightDir = Unity_SafeNormalize( UnityWorldSpaceLightDir( ase_worldPos ) );
			#endif //aseld
			half3 ase_worldNormal = i.worldNormal;
			half3 ase_normWorldNormal = normalize( ase_worldNormal );
			half dotResult2_g532 = dot( ase_worldlightDir , ase_normWorldNormal );
			half temp_output_21_0_g532 = ( RampThreshold316 + dotResult2_g532 );
			half clampResult19_g532 = clamp( temp_output_21_0_g532 , 0.0 , 1.0 );
			half saferPower20_g532 = abs( clampResult19_g532 );
			half _RampSmooth_Instance = UNITY_ACCESS_INSTANCED_PROP(_RampSmooth_arr, _RampSmooth);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch404 = Global_RampSmooth;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch404 = _RampSmooth_Instance;
			#else
				half staticSwitch404 = Global_RampSmooth;
			#endif
			half RampSmooth315 = staticSwitch404;
			half _CastedShadowIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_CastedShadowIntensity_arr, _CastedShadowIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch409 = Global_CastedShadowIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch409 = _CastedShadowIntensity_Instance;
			#else
				half staticSwitch409 = Global_CastedShadowIntensity;
			#endif
			half ExtraShadowIntensity313 = staticSwitch409;
			half temp_output_122_0_g530 = ExtraShadowIntensity313;
			half lerpResult14_g532 = lerp( 1.0 , ase_lightAtten , temp_output_122_0_g530);
			#if defined(LIGHTMAP_ON) && ( UNITY_VERSION < 560 || ( defined(LIGHTMAP_SHADOW_MIXING) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SCREEN) ) )//aselc
			half4 ase_lightColor = 0;
			#else //aselc
			half4 ase_lightColor = _LightColor0;
			#endif //aselc
			half _ShadowIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_ShadowIntensity_arr, _ShadowIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch407 = Global_ShadowIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch407 = _ShadowIntensity_Instance;
			#else
				half staticSwitch407 = Global_ShadowIntensity;
			#endif
			half ShadowAmount314 = staticSwitch407;
			half temp_output_93_0_g530 = ShadowAmount314;
			half4 lerpResult9_g532 = lerp( Color183 , ShadowColor85 , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g532 , RampSmooth315 ) ) * ( lerpResult14_g532 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * temp_output_93_0_g530 ));
			half dotResult31_g532 = dot( half3(0,1,0) , ase_normWorldNormal );
			half3 appendResult41_g532 = (half3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			half dotResult49_g532 = dot( half3(0,-1,0) , ase_normWorldNormal );
			half3 appendResult54_g532 = (half3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			half4 Diffuse133_g530 = saturate( ( ( lerpResult9_g532 + half4( ( saturate( ( ( dotResult31_g532 * 0.5 ) + 0.5 ) ) * ( appendResult41_g532 * Global_Sky_Color.a ) ) , 0.0 ) ) + half4( ( saturate( ( ( dotResult49_g532 * 0.5 ) + 0.5 ) ) * ( appendResult54_g532 * Global_Ground_Color.a ) ) , 0.0 ) ) );
			half4 _RimColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimColor_arr, _RimColor);
			half4 RimColor269 = _RimColor_Instance;
			half4 RimColor177_g530 = RimColor269;
			half3 ase_worldViewDir = normalize( UnityWorldSpaceViewDir( ase_worldPos ) );
			half _RimThreshold_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimThreshold_arr, _RimThreshold);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch737 = Global_RimThreshold;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch737 = _RimThreshold_Instance;
			#else
				half staticSwitch737 = Global_RimThreshold;
			#endif
			half RimScale309 = staticSwitch737;
			half Shadows134_g530 = temp_output_21_0_g532;
			half _RimShadowOffset_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowOffset_arr, _RimShadowOffset);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch740 = Global_RimShadowOffset;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch740 = _RimShadowOffset_Instance;
			#else
				half staticSwitch740 = Global_RimShadowOffset;
			#endif
			half RimShadowOffset754 = staticSwitch740;
			half saferPower37_g531 = abs( min( 0.0 , ( Shadows134_g530 + -RimShadowOffset754 ) ) );
			half _RimShadowPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowPower_arr, _RimShadowPower);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch741 = Global_RimShadowPower;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch741 = _RimShadowPower_Instance;
			#else
				half staticSwitch741 = Global_RimShadowPower;
			#endif
			half RimShadowPower755 = staticSwitch741;
			half _RimPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimPower_arr, _RimPower);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch738 = Global_RimPower;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch738 = _RimPower_Instance;
			#else
				half staticSwitch738 = Global_RimPower;
			#endif
			half RimPower752 = staticSwitch738;
			half fresnelNdotV6_g531 = dot( ase_worldNormal, ase_worldViewDir );
			half fresnelNode6_g531 = ( 0.0 + ( RimScale309 + ( 1.0 - pow( saferPower37_g531 , RimShadowPower755 ) ) ) * pow( max( 1.0 - fresnelNdotV6_g531 , 0.0001 ), RimPower752 ) );
			half _RimSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimSmoothness_arr, _RimSmoothness);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch739 = Global_RimSmoothness;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch739 = _RimSmoothness_Instance;
			#else
				half staticSwitch739 = Global_RimSmoothness;
			#endif
			half RimSmoothness753 = staticSwitch739;
			half lerpResult18_g531 = lerp( step( 0.01 , fresnelNode6_g531 ) , abs( fresnelNode6_g531 ) , RimSmoothness753);
			half ExtraShadowIntensity132_g530 = temp_output_122_0_g530;
			half lerpResult45_g531 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g530);
			half4 Rim157_g530 = ( ( ( lerpResult18_g531 * float4( 1,1,1,1 ) ) * lerpResult45_g531 ) * 1.0 );
			half _RimIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimIntensity_arr, _RimIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch742 = Global_RimIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch742 = _RimIntensity_Instance;
			#else
				half staticSwitch742 = Global_RimIntensity;
			#endif
			half RimIntensity756 = staticSwitch742;
			half RimIntensity178_g530 = RimIntensity756;
			half4 temp_output_162_0_g530 = ( Diffuse133_g530 + ( ( RimColor177_g530 * Rim157_g530 ) * RimIntensity178_g530 ) );
			half4 lerpResult173_g530 = lerp( Diffuse133_g530 , ( ( Diffuse133_g530 * ( 1.0 - Rim157_g530 ) ) + ( Rim157_g530 * RimColor177_g530 ) ) , RimIntensity178_g530);
			half _RimOperationAdd_Blend_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimOperationAdd_Blend_arr, _RimOperationAdd_Blend);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch743 = Global_RimOperationAdd_Blend;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch743 = _RimOperationAdd_Blend_Instance;
			#else
				half staticSwitch743 = Global_RimOperationAdd_Blend;
			#endif
			half RimOperation757 = staticSwitch743;
			half4 lerpResult167_g530 = lerp( temp_output_162_0_g530 , lerpResult173_g530 , RimOperation757);
			half3 temp_cast_2 = (0.01).xxx;
			float3 ase_vertex3Pos = mul( unity_WorldToObject, float4( i.worldPos , 1 ) );
			half4 appendResult6_g533 = (half4(ase_vertex3Pos.x , ase_vertex3Pos.y , ase_vertex3Pos.z , 1.0));
			half3 worldSpaceViewDir4_g533 = WorldSpaceViewDir( appendResult6_g533 );
			half3 normalizeResult16_g533 = normalize( worldSpaceViewDir4_g533 );
			half dotResult1_g533 = dot( normalizeResult16_g533 , reflect( -ase_worldlightDir , ase_normWorldNormal ) );
			half _SpecularDistance_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularDistance_arr, _SpecularDistance);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch411 = Global_SpecularDistance;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch411 = _SpecularDistance_Instance;
			#else
				half staticSwitch411 = Global_SpecularDistance;
			#endif
			half SpecularDistance312 = staticSwitch411;
			half _SpecularPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularPower_arr, _SpecularPower);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch412 = Global_SpecularPower;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch412 = _SpecularPower_Instance;
			#else
				half staticSwitch412 = Global_SpecularPower;
			#endif
			half SpecularPower311 = staticSwitch412;
			half3 temp_output_27_0_g533 = ( ase_lightColor.rgb * ase_lightColor.a * pow( saturate( ( max( dotResult1_g533 , 0.0 ) + SpecularDistance312 ) ) , SpecularPower311 ) );
			half _SpecularSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularSmoothness_arr, _SpecularSmoothness);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch734 = Global_SpecularSmoothness;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch734 = _SpecularSmoothness_Instance;
			#else
				half staticSwitch734 = Global_SpecularSmoothness;
			#endif
			half SpecularSmoothness735 = staticSwitch734;
			half3 lerpResult30_g533 = lerp( step( temp_cast_2 , temp_output_27_0_g533 ) , temp_output_27_0_g533 , SpecularSmoothness735);
			half _SpecularIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularIntensity_arr, _SpecularIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch413 = Global_SpecularIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch413 = _SpecularIntensity_Instance;
			#else
				half staticSwitch413 = Global_SpecularIntensity;
			#endif
			half SpecularIntensity310 = staticSwitch413;
			half lerpResult35_g533 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g530);
			half ShadowIntensity131_g530 = temp_output_93_0_g530;
			half4 _SpecularColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularColor_arr, _SpecularColor);
			half4 SpecularColor208 = _SpecularColor_Instance;
			half4 Specular144_g530 = saturate( ( half4( ( ( lerpResult30_g533 * SpecularIntensity310 ) * ( lerpResult35_g533 * ( 1.0 - ShadowIntensity131_g530 ) ) ) , 0.0 ) * SpecularColor208 ) );
			half4 BasicShading377 = saturate( ( lerpResult167_g530 + Specular144_g530 ) );
			half dotResult2_g534 = dot( ase_worldlightDir , ase_normWorldNormal );
			half temp_output_21_0_g534 = ( RampThreshold316 + dotResult2_g534 );
			half clampResult19_g534 = clamp( temp_output_21_0_g534 , 0.0 , 1.0 );
			half saferPower20_g534 = abs( clampResult19_g534 );
			half lerpResult14_g534 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity313);
			half4 lerpResult9_g534 = lerp( Color183 , ShadowColor85 , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g534 , RampSmooth315 ) ) * ( lerpResult14_g534 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * ShadowAmount314 ));
			half dotResult31_g534 = dot( half3(0,1,0) , ase_normWorldNormal );
			half3 appendResult41_g534 = (half3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			half dotResult49_g534 = dot( half3(0,-1,0) , ase_normWorldNormal );
			half3 appendResult54_g534 = (half3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			half4 LiteShading376 = saturate( ( ( lerpResult9_g534 + half4( ( saturate( ( ( dotResult31_g534 * 0.5 ) + 0.5 ) ) * ( appendResult41_g534 * Global_Sky_Color.a ) ) , 0.0 ) ) + half4( ( saturate( ( ( dotResult49_g534 * 0.5 ) + 0.5 ) ) * ( appendResult54_g534 * Global_Ground_Color.a ) ) , 0.0 ) ) );
			half4 UnlitShading373 = Color183;
			#if defined(_SHADING_BASIC)
				half4 staticSwitch302 = BasicShading377;
			#elif defined(_SHADING_LITE)
				half4 staticSwitch302 = LiteShading376;
			#elif defined(_SHADING_UNLIT)
				half4 staticSwitch302 = UnlitShading373;
			#else
				half4 staticSwitch302 = BasicShading377;
			#endif
			half4 Shading497 = staticSwitch302;
			half3 gammaToLinear452 = GammaToLinearSpace( Shading497.rgb );
			half3 hsvTorgb2_g535 = RGBToHSV( half4( gammaToLinear452 , 0.0 ).rgb );
			half3 hsvTorgb3_g535 = HSVToRGB( half3(( HueShift288 + hsvTorgb2_g535.x ),hsvTorgb2_g535.y,hsvTorgb2_g535.z) );
			half _Brightness_Instance = UNITY_ACCESS_INSTANCED_PROP(_Brightness_arr, _Brightness);
			half Brightness306 = ( Global_Brightness + _Brightness_Instance );
			half4 temp_output_1_0_g537 = saturate( ( ( ( Contrast439 * ( half4( hsvTorgb3_g535 , 0.0 ) + -0.5 ) ) + 0.5 ) + Brightness306 ) );
			half dotResult7_g537 = dot( temp_output_1_0_g537 , half4( half3(0.299,0.587,0.114) , 0.0 ) );
			half4 temp_cast_12 = (dotResult7_g537).xxxx;
			half _Saturation_Instance = UNITY_ACCESS_INSTANCED_PROP(_Saturation_arr, _Saturation);
			half Saturation307 = ( Global_Saturation * _Saturation_Instance );
			half4 lerpResult9_g537 = lerp( temp_cast_12 , temp_output_1_0_g537 , Saturation307);
			half4 temp_output_7_0_g538 = saturate( lerpResult9_g537 );
			half3 linearToGamma3_g538 = LinearToGammaSpace( temp_output_7_0_g538.rgb );
			half _Gamma_Instance = UNITY_ACCESS_INSTANCED_PROP(_Gamma_arr, _Gamma);
			half Gamma459 = ( Global_Gamma * _Gamma_Instance );
			half4 lerpResult1_g538 = lerp( temp_output_7_0_g538 , half4( linearToGamma3_g538 , 0.0 ) , Gamma459);
			c.rgb = saturate( lerpResult1_g538 ).rgb;
			c.a = Opacity1011;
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
		#pragma surface surf StandardCustomLighting alpha:fade keepalpha fullforwardshadows 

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
			sampler3D _DitherMaskLOD;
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
				UnityGI gi;
				UNITY_INITIALIZE_OUTPUT( UnityGI, gi );
				o.Alpha = LightingStandardCustomLighting( o, worldViewDir, gi ).a;
				#if defined( CAN_SKIP_VPOS )
				float2 vpos = IN.pos;
				#endif
				half alphaRef = tex3D( _DitherMaskLOD, float3( vpos.xy * 0.25, o.Alpha * 0.9375 ) ).a;
				clip( alphaRef - 0.01 );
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
Node;AmplifyShaderEditor.CommentaryNode;1005;-1109.587,-2274.983;Inherit;False;992.3813;385.033;Comment;6;1011;1010;1009;1008;1007;1006;Texture Processing;1,1,1,1;0;0
Node;AmplifyShaderEditor.TexturePropertyNode;1006;-1066.897,-2182.184;Inherit;True;Property;_MainTex;MainTex;2;1;[NoScaleOffset];Create;True;0;0;0;False;0;False;None;None;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.SamplerNode;1007;-841.9719,-2180.39;Inherit;True;Property;_TextureSample0;Texture Sample 0;27;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;1008;-493.972,-2155.39;Inherit;False;MainTexture;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;304;-1890.666,-2981.206;Inherit;False;748.2096;1110.262;Comment;10;208;269;297;207;267;57;86;424;183;85;Colors;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;330;-3045.963,-4019.513;Inherit;False;1102.857;3847.522;Comment;78;459;307;468;469;465;306;449;439;464;463;288;196;467;462;299;466;287;438;312;311;316;315;753;313;735;752;754;310;309;314;737;403;738;742;741;743;404;739;734;412;407;413;740;411;409;219;748;749;731;405;402;68;414;732;659;744;736;271;406;745;200;300;722;408;214;730;70;624;733;747;410;658;415;746;172;755;757;756;Properties;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;730;-2993.753,-1159.532;Inherit;False;InstancedProperty;_RimOperationAdd_Blend;Rim Operation Add_Blend;16;1;[Enum];Create;True;0;2;Additive;0;Blend;1;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;624;-2988.501,-2555.169;Inherit;False;InstancedProperty;_SpecularSmoothness;Specular Smoothness;13;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;214;-2984.229,-3406.875;Inherit;False;InstancedProperty;_ShadowIntensity;Shadow Intensity;9;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;0.6083065;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;732;-2991.753,-1512.532;Inherit;False;InstancedProperty;_RimShadowPower;Rim Shadow Power;21;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;1;0;0.001;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;424;-1844.901,-2890.545;Inherit;False;1008;MainTexture;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;733;-2989.371,-2655.221;Inherit;False;Global;Global_SpecularSmoothness;Global_Specular Smoothness;29;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;658;-2990.569,-1846.37;Inherit;False;InstancedProperty;_RimSmoothness;Rim Smoothness;19;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;405;-2984.748,-3738.878;Inherit;False;Global;Global_RampSmooth;Global_RampSmooth;5;0;Create;True;0;0;0;False;0;False;1;1.198;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;271;-2991.965,-2181.752;Inherit;False;InstancedProperty;_RimThreshold;Rim Threshold;17;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;1;1;-1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;406;-2985.704,-3516.158;Inherit;False;Global;Global_ShadowIntensity;Global_ShadowIntensity;7;0;Create;True;0;0;0;False;0;False;1;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;414;-2974.354,-2842.863;Inherit;False;Global;Global_SpecularPower;Global_SpecularPower;10;0;Create;True;0;0;0;False;0;False;8;0;1;256;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;744;-2997.621,-2098.645;Inherit;False;Global;Global_RimPower;Global_Rim Power;33;0;Create;True;0;0;0;False;0;False;5;0;0.01;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;415;-2982.354,-2449.863;Inherit;False;Global;Global_SpecularIntensity;Global_SpecularIntensity;11;0;Create;True;0;0;0;False;0;False;0.3;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;200;-2980.617,-3631.971;Inherit;False;InstancedProperty;_RampSmooth;Ramp Smooth;7;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;749;-3006.985,-1247.404;Inherit;False;Global;Global_RimOperationAdd_Blend;Global_Rim Operation Add_Blend;41;1;[IntRange];Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;731;-2983.753,-1685.533;Inherit;False;InstancedProperty;_RimShadowOffset;Rim Shadow Offset;20;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;745;-2994.621,-1928.645;Inherit;False;Global;Global_RimSmoothness;Global_Rim Smoothness;34;0;Create;True;0;0;0;False;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;300;-2975.105,-3190.381;Inherit;False;InstancedProperty;_CastedShadowIntensity;Casted Shadow Intensity;8;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;748;-2996.385,-1422.44;Inherit;False;Global;Global_RimIntensity;Global_Rim Intensity;35;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;410;-2970.803,-3062.096;Inherit;False;Global;Global_SpecularDistance;Global_SpecularDistance;9;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;746;-2989.621,-1762.645;Inherit;False;Global;Global_RimShadowOffset;Global_Rim Shadow Offset;42;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;68;-2975.744,-2750.702;Inherit;False;InstancedProperty;_SpecularPower;Specular Power;12;0;Create;True;0;0;0;False;3;PowerSlider(8.0);ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;8;4;1;256;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;219;-2968.287,-2957.159;Inherit;False;InstancedProperty;_SpecularDistance;Specular Distance;11;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;57;-1860.997,-2797.02;Inherit;False;InstancedProperty;_Color;Color;3;0;Create;True;0;0;0;False;2;Header(Color);Space;False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;722;-2997.298,-2014.444;Inherit;False;InstancedProperty;_RimPower;Rim Power;18;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;5;0;0.01;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;736;-2990.769,-2271.923;Inherit;False;Global;Global_RimThreshold;Global_Rim Threshold;32;0;Create;True;0;0;0;False;0;False;1;0;-1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;747;-2990.621,-1599.644;Inherit;False;Global;Global_RimShadowPower;Global_Rim Shadow Power;43;0;Create;True;0;0;0;False;0;False;1;0;0.001;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;70;-2987.96,-2361.789;Inherit;False;InstancedProperty;_SpecularIntensity;Specular Intensity;14;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0.3;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;172;-2981.657,-3868.512;Inherit;False;InstancedProperty;_RampThreshold;Ramp Threshold;6;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;408;-2970.704,-3288.158;Inherit;False;Global;Global_CastedShadowIntensity;Global_CastedShadowIntensity;6;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic, Lite);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;659;-2993.569,-1336.37;Inherit;False;InstancedProperty;_RimIntensity;Rim Intensity;22;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;402;-2980.906,-3952.046;Inherit;False;Global;Global_RampThreshold;Global_RampThreshold;18;0;Create;True;0;0;0;False;0;False;0;-0.021;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;411;-2602.201,-3037.896;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;734;-2619.371,-2632.221;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;404;-2613.748,-3681.878;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;742;-2633.927,-1398.046;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;207;-1864.789,-2277.388;Inherit;False;InstancedProperty;_SpecularColor;Specular Color;10;0;Create;True;0;0;0;False;3;Header(Specular);Space;ShowIf(Advanced, Basic);False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;297;-1526.979,-2867.664;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;267;-1856.304,-2076.405;Inherit;False;InstancedProperty;_RimColor;Rim Color;15;0;Create;True;0;0;0;False;3;Header(Rim);Space;ShowIf(Advanced, Basic);False;0.5518868,1,0.9771387,1;0.5518868,1,0.9771387,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;412;-2607.802,-2818.195;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;740;-2626.749,-1747.011;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;403;-2599.438,-3931.949;Inherit;False;Property;_GlobalSettings;GlobalSettings;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;2;Default;Override;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;743;-2629.749,-1195.009;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;741;-2634.749,-1573.01;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;739;-2625.749,-1908.011;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;413;-2612.768,-2440.44;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;737;-2618.769,-2250.923;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;407;-2610.704,-3486.158;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;738;-2618.769,-2061.923;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;86;-1860.578,-2477.626;Inherit;False;InstancedProperty;_ShadowColor;Shadow Color;5;0;Create;True;0;0;0;False;3;Header(Shadow);Space;ShowIf(Advanced, Basic, Lite);False;0,0,0,0;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;409;-2614,-3253.158;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;753;-2324.534,-1893.564;Inherit;False;RimSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;85;-1590.161,-2463.129;Inherit;False;ShadowColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;208;-1584.615,-2246.417;Inherit;False;SpecularColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;316;-2306.631,-3929.835;Inherit;False;RampThreshold;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;757;-2342.768,-1205.653;Inherit;False;RimOperation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;313;-2327.031,-3250.995;Inherit;False;ExtraShadowIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;348;-895.6183,-714.7356;Inherit;False;1191.992;762.0909;Comment;7;376;338;337;336;335;334;333;Lite Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;366;371.2928,-707.8359;Inherit;False;1184.746;1609.385;;20;377;652;359;353;351;352;357;356;350;653;355;354;358;758;760;761;762;763;764;765;Basic Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;754;-2327.534,-1736.564;Inherit;False;RimShadowOffset;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;314;-2313.448,-3484.045;Inherit;False;ShadowAmount;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;183;-1353.418,-2867.267;Inherit;False;Color;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;312;-2317.308,-3018.945;Inherit;False;SpecularDistance;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;752;-2296.534,-2048.564;Inherit;False;RimPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;269;-1589.655,-2074.164;Inherit;False;RimColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;315;-2312.938,-3687.069;Inherit;False;RampSmooth;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;310;-2316.473,-2439.094;Inherit;False;SpecularIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;756;-2333.769,-1389.654;Inherit;False;RimIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;735;-2322.371,-2631.221;Inherit;False;SpecularSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;309;-2326.317,-2263.604;Inherit;False;RimScale;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;311;-2311.14,-2823.754;Inherit;False;SpecularPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;755;-2342.769,-1573.654;Inherit;False;RimShadowPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;353;467.2928,-405.2726;Inherit;False;315;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;352;458.2928,-483.2728;Inherit;False;316;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;338;-814.4174,-189.8727;Inherit;False;313;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;762;430.7738,549.6777;Inherit;False;754;RimShadowOffset;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;336;-768.4174,-345.8726;Inherit;False;315;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;334;-759.9852,-509.1648;Inherit;False;85;ShadowColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;359;438.2928,135.7278;Inherit;False;310;SpecularIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;337;-786.4174,-271.8727;Inherit;False;314;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;335;-777.4174,-423.8727;Inherit;False;316;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;333;-749.8793,-598.4355;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;351;466.7247,-569.5651;Inherit;False;85;ShadowColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;760;472.7738,385.6778;Inherit;False;752;RimPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;355;421.2928,-249.2726;Inherit;False;313;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;356;463.6178,-176.6951;Inherit;False;208;SpecularColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;765;456.7738,795.6777;Inherit;False;757;RimOperation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;761;440.7738,466.6778;Inherit;False;753;RimSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;375;-1833.51,-597.777;Inherit;False;873.0525;350.1234;Comment;2;368;373;Unlit Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;764;458.7738,713.6777;Inherit;False;756;RimIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;357;445.2928,-98.27276;Inherit;False;312;SpecularDistance;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;350;489.8307,-657.8361;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;763;433.7738,630.6777;Inherit;False;755;RimShadowPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;758;429.7738,60.67764;Inherit;False;735;SpecularSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;653;479.3508,214.4113;Inherit;False;269;RimColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;354;449.2928,-331.2727;Inherit;False;314;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;358;462.2928,-23.27277;Inherit;False;311;SpecularPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;652;470.8138,299.6588;Inherit;False;309;RimScale;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;992;881.8698,-211.8848;Inherit;False;CustomLighting;-1;;530;6ebff8702ed09a04ca8e87b513c2bed4;0;19;36;COLOR;1,1,1,0;False;44;COLOR;0,0,0,0;False;53;FLOAT;0;False;84;FLOAT;1;False;93;FLOAT;1;False;122;FLOAT;0;False;136;COLOR;1,1,1,0;False;138;FLOAT;0;False;137;FLOAT;8;False;140;FLOAT;0;False;141;FLOAT;0.2;False;146;COLOR;1,1,1,0;False;147;FLOAT;1;False;148;FLOAT;5;False;149;FLOAT;0;False;155;FLOAT;0;False;156;FLOAT;1;False;150;FLOAT;0.2;False;161;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;368;-1737.659,-467.7768;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;991;-424.4873,-480.9607;Inherit;False;Diffuse;-1;;534;73ca03b702fa91b46929c8e4029eac0f;0;6;3;COLOR;1,1,1,0;False;4;COLOR;0,0,0,0;False;17;FLOAT;0;False;18;FLOAT;1;False;10;FLOAT;1;False;15;FLOAT;1;False;2;COLOR;0;FLOAT;25
Node;AmplifyShaderEditor.RegisterLocalVarNode;373;-1310.457,-467.9137;Inherit;False;UnlitShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;377;1322.062,-101.9134;Inherit;False;BasicShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;457;-1895.331,-1525.137;Inherit;False;2552.716;573.7571;Comment;15;456;460;447;445;442;437;440;452;443;497;302;381;379;380;878;Color Correction;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;376;-23.78034,-480.1712;Inherit;False;LiteShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;381;-1877.331,-1484.36;Inherit;False;377;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;380;-1873.331,-1320.359;Inherit;False;373;UnlitShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;379;-1872.331,-1394.36;Inherit;False;376;LiteShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;466;-3000.656,-845.6559;Inherit;False;Global;Global_Brightness;Global_Brightness;17;0;Create;True;0;0;0;False;0;False;1;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;287;-3003.097,-299.7239;Inherit;False;InstancedProperty;_HueShift;Hue Shift;27;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;302;-1586.531,-1406.559;Inherit;False;Property;_Shading;Shading;0;0;Create;True;0;0;0;False;2;Header(Main);Space;False;0;0;0;True;;KeywordEnum;3;Basic;Lite;Unlit;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;462;-3003.604,-1048.761;Inherit;False;Global;Global_Contrast;Global_Contrast;16;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;438;-3000.311,-958.5049;Inherit;False;InstancedProperty;_Contrast;Contrast;23;0;Create;True;0;0;0;False;2;Header(Color Correction);Space;False;1;0;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;299;-2999.988,-760.6719;Inherit;False;InstancedProperty;_Brightness;Brightness;24;0;Create;True;0;0;0;False;0;False;0;1;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;463;-2621.604,-1006.761;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;467;-2997.656,-671.6559;Inherit;False;Global;Global_Saturation;Global_Saturation;18;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;497;-1223.811,-1349.383;Inherit;False;Shading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;288;-2685.406,-302.1599;Inherit;False;HueShift;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;464;-2614.604,-818.7599;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;196;-2999.277,-592.5679;Inherit;False;InstancedProperty;_Saturation;Saturation;25;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;443;-993.5167,-1216.705;Inherit;False;288;HueShift;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;306;-2364.944,-823.1309;Inherit;False;Brightness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;469;-3001.656,-500.6559;Inherit;False;Global;Global_Gamma;Global_Gamma;19;0;Create;True;0;0;0;False;0;False;0;1;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;439;-2367.51,-989.3048;Inherit;False;Contrast;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;465;-2608.604,-655.7609;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;449;-3005.768,-415.6998;Inherit;False;InstancedProperty;_Gamma;Gamma;26;0;Create;True;0;0;0;False;0;False;1;0;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.GammaToLinearNode;452;-965.6266,-1334.706;Inherit;False;0;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;307;-2366.944,-665.1309;Inherit;False;Saturation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;440;-578.9672,-1218.848;Inherit;False;439;Contrast;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;468;-2599.656,-462.6549;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;437;-587.6252,-1127.826;Inherit;False;306;Brightness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;442;-720.627,-1302.227;Inherit;False;HueShift;-1;;535;7bf085d763c41b347b965962bb17edb3;0;2;1;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;1009;-812.547,-1983.11;Inherit;False;InstancedProperty;_Opacity;Opacity;4;0;Create;True;0;0;0;False;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1010;-483.6895,-2057.843;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;878;-315.3089,-1298.239;Inherit;False;ContrastAndBrightness;-1;;536;724e85c55bc653742b4bde12565a05c1;0;3;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;6;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;445;-222.3336,-1165.137;Inherit;False;307;Saturation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;459;-2376.982,-470.1268;Inherit;False;Gamma;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1011;-331.6659,-2038.906;Inherit;False;Opacity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;447;24.29643,-1278.239;Inherit;False;SaturateColor;-1;;537;e43b9161afcb39847ad151c18bc15089;0;2;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;460;65.63246,-1164.463;Inherit;False;459;Gamma;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;456;344.7003,-1277.092;Inherit;False;GammaCorrection;-1;;538;2496b24f9fa761046bab208002f25f7b;0;2;7;COLOR;0,0,0,0;False;5;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1012;719.59,-1378.576;Inherit;False;1011;Opacity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;1004;955.6282,-1524.955;Half;False;True;-1;2;PinpinMaterialEditor;0;0;CustomLighting;Pinpin/CustomLighting/TransparentDS;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;False;False;False;False;False;False;Off;0;False;;0;False;;False;0;False;;0;False;;False;0;Transparent;0.5;True;True;0;False;Transparent;;Transparent;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;2;5;False;;10;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;1007;0;1006;0
WireConnection;1008;0;1007;0
WireConnection;411;1;410;0
WireConnection;411;0;219;0
WireConnection;734;1;733;0
WireConnection;734;0;624;0
WireConnection;404;1;405;0
WireConnection;404;0;200;0
WireConnection;742;1;748;0
WireConnection;742;0;659;0
WireConnection;297;0;424;0
WireConnection;297;1;57;0
WireConnection;412;1;414;0
WireConnection;412;0;68;0
WireConnection;740;1;746;0
WireConnection;740;0;731;0
WireConnection;403;1;402;0
WireConnection;403;0;172;0
WireConnection;743;1;749;0
WireConnection;743;0;730;0
WireConnection;741;1;747;0
WireConnection;741;0;732;0
WireConnection;739;1;745;0
WireConnection;739;0;658;0
WireConnection;413;1;415;0
WireConnection;413;0;70;0
WireConnection;737;1;736;0
WireConnection;737;0;271;0
WireConnection;407;1;406;0
WireConnection;407;0;214;0
WireConnection;738;1;744;0
WireConnection;738;0;722;0
WireConnection;409;1;408;0
WireConnection;409;0;300;0
WireConnection;753;0;739;0
WireConnection;85;0;86;0
WireConnection;208;0;207;0
WireConnection;316;0;403;0
WireConnection;757;0;743;0
WireConnection;313;0;409;0
WireConnection;754;0;740;0
WireConnection;314;0;407;0
WireConnection;183;0;297;0
WireConnection;312;0;411;0
WireConnection;752;0;738;0
WireConnection;269;0;267;0
WireConnection;315;0;404;0
WireConnection;310;0;413;0
WireConnection;756;0;742;0
WireConnection;735;0;734;0
WireConnection;309;0;737;0
WireConnection;311;0;412;0
WireConnection;755;0;741;0
WireConnection;992;36;350;0
WireConnection;992;44;351;0
WireConnection;992;53;352;0
WireConnection;992;84;353;0
WireConnection;992;93;354;0
WireConnection;992;122;355;0
WireConnection;992;136;356;0
WireConnection;992;138;357;0
WireConnection;992;137;358;0
WireConnection;992;140;758;0
WireConnection;992;141;359;0
WireConnection;992;146;653;0
WireConnection;992;147;652;0
WireConnection;992;148;760;0
WireConnection;992;149;761;0
WireConnection;992;155;762;0
WireConnection;992;156;763;0
WireConnection;992;150;764;0
WireConnection;992;161;765;0
WireConnection;991;3;333;0
WireConnection;991;4;334;0
WireConnection;991;17;335;0
WireConnection;991;18;336;0
WireConnection;991;10;337;0
WireConnection;991;15;338;0
WireConnection;373;0;368;0
WireConnection;377;0;992;0
WireConnection;376;0;991;0
WireConnection;302;1;381;0
WireConnection;302;0;379;0
WireConnection;302;2;380;0
WireConnection;463;0;462;0
WireConnection;463;1;438;0
WireConnection;497;0;302;0
WireConnection;288;0;287;0
WireConnection;464;0;466;0
WireConnection;464;1;299;0
WireConnection;306;0;464;0
WireConnection;439;0;463;0
WireConnection;465;0;467;0
WireConnection;465;1;196;0
WireConnection;452;0;497;0
WireConnection;307;0;465;0
WireConnection;468;0;469;0
WireConnection;468;1;449;0
WireConnection;442;1;452;0
WireConnection;442;5;443;0
WireConnection;1010;0;1007;4
WireConnection;1010;1;1009;0
WireConnection;878;1;442;0
WireConnection;878;2;440;0
WireConnection;878;6;437;0
WireConnection;459;0;468;0
WireConnection;1011;0;1010;0
WireConnection;447;1;878;0
WireConnection;447;2;445;0
WireConnection;456;7;447;0
WireConnection;456;5;460;0
WireConnection;1004;9;1012;0
WireConnection;1004;13;456;0
ASEEND*/
//CHKSM=FC382E660DD61CF04F9DA96D7F2C19B392960E0A