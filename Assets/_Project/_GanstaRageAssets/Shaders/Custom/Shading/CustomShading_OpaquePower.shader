// Upgrade NOTE: upgraded instancing buffer 'PinpinCustomLightingLightup' to new syntax.

// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/CustomLighting/Lightup"
{
	Properties
	{
		[ToggleUI]_Debug("Debug", Float) = 0
		[Header(Main)][Space][KeywordEnum(Basic,Lite,Unlit,Advanced)] _Shading("Shading", Float) = 0
		[KeywordEnum(Default,Override)] _GlobalSettings("GlobalSettings", Float) = 0
		[Toggle(_SWAPTEXTURE_ON)] _SwapTexture("SwapTexture", Float) = 0
		[IntRange][ShowIf(Swaptexture_on)]_NewLine0("New Line 0", Range( 0 , 15)) = 0
		[IntRange][ShowIf(Swaptexture_on)]_NewLine1("New Line 1", Range( 0 , 15)) = 1
		[IntRange][ShowIf(Swaptexture_on)]_NewLine2("New Line 2", Range( 0 , 15)) = 2
		[IntRange][ShowIf(Swaptexture_on)]_NewLine3("New Line 3", Range( 0 , 15)) = 3
		[IntRange][ShowIf(Swaptexture_on)]_NewLine4("New Line 4", Range( 0 , 15)) = 4
		[IntRange][ShowIf(Swaptexture_on)]_NewLine5("New Line 5", Range( 0 , 15)) = 5
		[IntRange][ShowIf(Swaptexture_on)]_NewLine6("New Line 6", Range( 0 , 15)) = 6
		[IntRange][ShowIf(Swaptexture_on)]_NewLine7("New Line 7", Range( 0 , 15)) = 7
		[IntRange][ShowIf(Swaptexture_on)]_NewLine8("New Line 8", Range( 0 , 15)) = 8
		[IntRange][ShowIf(Swaptexture_on)]_NewLine9("New Line 9", Range( 0 , 15)) = 9
		[IntRange][ShowIf(Swaptexture_on)]_NewLine10("New Line 10", Range( 0 , 15)) = 10
		[IntRange][ShowIf(Swaptexture_on)]_NewLine11("New Line 11", Range( 0 , 15)) = 11
		[IntRange][ShowIf(Swaptexture_on)]_NewLine12("New Line 12", Range( 0 , 15)) = 12
		[IntRange][ShowIf(Swaptexture_on)]_NewLine13("New Line 13", Range( 0 , 15)) = 13
		[IntRange][ShowIf(Swaptexture_on)]_NewLine14("New Line 14", Range( 0 , 15)) = 14
		[IntRange][ShowIf(Swaptexture_on)]_NewLine15("New Line 15", Range( 0 , 15)) = 15
		[Toggle(_WORLDUV_ON)] _WorldUV("WorldUV", Float) = 0
		[Enum(XZ,0,XY,1)][ShowOnlyIf(Worlduv_on)]_PlaneCoordinate("Plane Coordinate", Float) = 0
		[ShowOnlyIf(Worlduv_on)]_WorldTiling("World Tiling", Float) = 1
		[Header(Color)][Space]_Color("Color", Color) = (1,1,1,1)
		[NoScaleOffset]_MainTex("MainTex", 2D) = "white" {}
		[Header(Shadow)][Space][ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_ShadowColor("Shadow Color", Color) = (0,0,0,0)
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampThreshold("Ramp Threshold", Range( -1 , 1)) = 0
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampSmooth("Ramp Smooth", Range( 0.01 , 2)) = 1
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_CastedShadowIntensity("Casted Shadow Intensity", Range( 0 , 1)) = 1
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_ShadowIntensity("Shadow Intensity", Range( 0 , 1)) = 1
		[ShowIf(Advanced, Basic)]_SpecularDistance("Specular Distance", Range( -1 , 1)) = 0
		[PowerSlider(8.0)][ShowIf(Advanced, Basic)]_SpecularPower("Specular Power", Range( 1 , 256)) = 8
		[ShowIf(Advanced, Basic)]_SpecularSmoothness("Specular Smoothness", Range( 0 , 1)) = 0
		[ShowIf(Advanced, Basic)]_SpecularIntensity("Specular Intensity", Range( 0 , 1)) = 0.3
		[Enum(Additive,0,Blend,1)][ShowIf(Advanced, Basic)]_RimOperationAdd_Blend("Rim Operation Add_Blend", Range( 0 , 1)) = 0
		[ShowIf(Advanced, Basic)]_RimThreshold("Rim Threshold", Range( -1 , 2)) = 1
		[ShowIf(Advanced, Basic)]_RimPower("Rim Power", Range( 0.01 , 5)) = 5
		[ShowIf(Advanced, Basic)]_RimSmoothness("Rim Smoothness", Range( 0 , 1)) = 1
		[ShowIf(Advanced, Basic)]_RimShadowOffset("Rim Shadow Offset", Range( -1 , 1)) = 0
		[ShowIf(Advanced, Basic)]_RimShadowPower("Rim Shadow Power", Range( 0.001 , 1)) = 1
		[ShowIf(Advanced, Basic)]_RimIntensity("Rim Intensity", Range( 0 , 1)) = 0
		[ShowIf(Advanced)][Header(Highlight)][Space][KeywordEnum(SingleColor,Rainbow,CustomGradient)] _HighlightType("Highlight Type", Float) = 0
		[ShowIf(Advanced)][ShowOnlyIf(Single)]_HighlightColor("Highlight Color", Color) = (1,1,1,1)
		[NoScaleOffset][ShowIf(Advanced)][ShowOnlyIf(CustomGradient)]_HighlightGradient("Highlight Gradient", 2D) = "white" {}
		[Enum(Additive,0,Blend,1)][ShowIf(Advanced)]_HighlightOperation("Highlight Operation", Range( 0 , 1)) = 0
		[ShowIf(Advanced)]_HighlightScale("Highlight Scale", Range( 0 , 5)) = 2
		[ShowIf(Advanced)]_HighlightPower("Highlight Power", Range( 0 , 5)) = 5
		[ShowOnlyIf(Advanced)][ShowIf(CustomGradient, Rainbow)][Space]_HighlightSpeed("Highlight Speed", Range( -5 , 5)) = 0
		[ShowOnlyIf(Advanced)][ShowIf(CustomGradient, Rainbow)]_HighlightRotation("Highlight Rotation", Range( 0 , 360)) = 228.7059
		[ShowOnlyIf(Advanced)][ShowIf(CustomGradient, Rainbow)]_HighlightTiling("Highlight Tiling", Range( 0 , 5)) = 1
		[ShowOnlyIf(Rainbow)][ShowIf(Advanced)][Space]_HighlightContrast("Highlight Contrast", Range( 0 , 1)) = 1
		[ShowOnlyIf(Rainbow)][ShowIf(Advanced)]_HighlightSaturation("Highlight Saturation", Range( 0 , 1)) = 1
		[ShowOnlyIf(Rainbow)][ShowIf(Advanced)]_HighlightGamma("Highlight Gamma", Range( -2 , 4)) = 1
		[ShowIf(Advanced)]_HighlightValue("Highlight Value", Range( 0 , 1)) = 0
		[Header(Color Correction)][Space]_Contrast("Contrast", Range( 0 , 2)) = 1
		_Brightness("Brightness", Range( -1 , 1)) = 0
		_Saturation("Saturation", Range( 0 , 2)) = 1
		_Gamma("Gamma", Range( -1 , 3)) = 1
		_HueShift("Hue Shift", Range( 0 , 1)) = 0
		_PowerColor("PowerColor", Color) = (1,0,0.4209614,1)
		_WhiteAlphaGradient("WhiteAlphaGradient", 2D) = "white" {}
		_Power("Power", Range( 0 , 1)) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" "IsEmissive" = "true"  }
		Cull Back
		CGINCLUDE
		#include "UnityPBSLighting.cginc"
		#include "UnityShaderVariables.cginc"
		#include "UnityCG.cginc"
		#include "Lighting.cginc"
		#pragma target 3.0
		#pragma multi_compile_instancing
		#pragma shader_feature_local _SHADING_BASIC _SHADING_LITE _SHADING_UNLIT _SHADING_ADVANCED
		#pragma shader_feature_local _SWAPTEXTURE_ON
		#pragma shader_feature_local _WORLDUV_ON
		#pragma shader_feature_local _GLOBALSETTINGS_DEFAULT _GLOBALSETTINGS_OVERRIDE
		#pragma shader_feature_local _HIGHLIGHTTYPE_SINGLECOLOR _HIGHLIGHTTYPE_RAINBOW _HIGHLIGHTTYPE_CUSTOMGRADIENT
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

		uniform sampler2D _WhiteAlphaGradient;
		uniform float _Debug;
		uniform float Global_UnscaledTime;
		uniform float4 _PowerColor;
		uniform float _Power;
		uniform float Global_Contrast;
		uniform sampler2D _MainTex;
		uniform float4 Global_Shadow_Color;
		uniform float Global_RampThreshold;
		uniform float Global_RampSmooth;
		uniform float Global_CastedShadowIntensity;
		uniform float Global_ShadowIntensity;
		uniform float4 Global_Sky_Color;
		uniform float4 Global_Ground_Color;
		uniform sampler2D _HighlightGradient;
		uniform float Global_Brightness;
		uniform float Global_Saturation;
		uniform float Global_Gamma;

		UNITY_INSTANCING_BUFFER_START(PinpinCustomLightingLightup)
			UNITY_DEFINE_INSTANCED_PROP(float4, _ShadowColor)
#define _ShadowColor_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float4, _Color)
#define _Color_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float4, _HighlightColor)
#define _HighlightColor_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _Contrast)
#define _Contrast_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RimShadowPower)
#define _RimShadowPower_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RimPower)
#define _RimPower_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RimSmoothness)
#define _RimSmoothness_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RimIntensity)
#define _RimIntensity_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RimOperationAdd_Blend)
#define _RimOperationAdd_Blend_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularDistance)
#define _SpecularDistance_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularPower)
#define _SpecularPower_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularSmoothness)
#define _SpecularSmoothness_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _SpecularIntensity)
#define _SpecularIntensity_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightScale)
#define _HighlightScale_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightPower)
#define _HighlightPower_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightContrast)
#define _HighlightContrast_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightTiling)
#define _HighlightTiling_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightRotation)
#define _HighlightRotation_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightSpeed)
#define _HighlightSpeed_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightSaturation)
#define _HighlightSaturation_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightGamma)
#define _HighlightGamma_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightValue)
#define _HighlightValue_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HighlightOperation)
#define _HighlightOperation_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _Brightness)
#define _Brightness_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RimShadowOffset)
#define _RimShadowOffset_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RimThreshold)
#define _RimThreshold_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _ShadowIntensity)
#define _ShadowIntensity_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _CastedShadowIntensity)
#define _CastedShadowIntensity_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _HueShift)
#define _HueShift_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _WorldTiling)
#define _WorldTiling_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _PlaneCoordinate)
#define _PlaneCoordinate_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine0)
#define _NewLine0_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine1)
#define _NewLine1_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine2)
#define _NewLine2_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine3)
#define _NewLine3_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine4)
#define _NewLine4_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine5)
#define _NewLine5_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine6)
#define _NewLine6_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine7)
#define _NewLine7_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine8)
#define _NewLine8_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine9)
#define _NewLine9_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine10)
#define _NewLine10_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine11)
#define _NewLine11_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine12)
#define _NewLine12_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine13)
#define _NewLine13_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine14)
#define _NewLine14_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _NewLine15)
#define _NewLine15_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RampThreshold)
#define _RampThreshold_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _RampSmooth)
#define _RampSmooth_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _Saturation)
#define _Saturation_arr PinpinCustomLightingLightup
			UNITY_DEFINE_INSTANCED_PROP(float, _Gamma)
#define _Gamma_arr PinpinCustomLightingLightup
		UNITY_INSTANCING_BUFFER_END(PinpinCustomLightingLightup)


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
			float _WorldTiling_Instance = UNITY_ACCESS_INSTANCED_PROP(_WorldTiling_arr, _WorldTiling);
			float3 break860 = ( ase_worldPos * _WorldTiling_Instance );
			float2 appendResult863 = (float2(break860.x , break860.z));
			float2 appendResult864 = (float2(break860.x , break860.y));
			float _PlaneCoordinate_Instance = UNITY_ACCESS_INSTANCED_PROP(_PlaneCoordinate_arr, _PlaneCoordinate);
			float2 lerpResult862 = lerp( appendResult863 , appendResult864 , _PlaneCoordinate_Instance);
			#ifdef _WORLDUV_ON
				float2 staticSwitch868 = lerpResult862;
			#else
				float2 staticSwitch868 = i.uv_texcoord;
			#endif
			float2 UV854 = staticSwitch868;
			float2 uv16_g83 = i.uv_texcoord;
			float2 break24_g83 = uv16_g83;
			float inputline26_g83 = floor( 0.0 );
			float _NewLine0_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine0_arr, _NewLine0);
			float copiedline29_g83 = floor( _NewLine0_Instance );
			float count33_g83 = 16.0;
			float2 appendResult57_g83 = (float2(break24_g83.x , ( break24_g83.y + ( -( inputline26_g83 - copiedline29_g83 ) / count33_g83 ) )));
			float4 copiedcolor43_g83 = tex2D( _MainTex, appendResult57_g83 );
			float temp_output_18_0_g84 = ( 1.0 / count33_g83 );
			float temp_output_9_0_g83 = step( abs( ( ( ( 2.0 * uv16_g83.y ) + -temp_output_18_0_g84 ) - ( floor( inputline26_g83 ) * ( temp_output_18_0_g84 * 2.0 ) ) ) ) , temp_output_18_0_g84 );
			float4 temp_output_45_0_g83 = ( copiedcolor43_g83 * temp_output_9_0_g83 );
			float2 uv16_g85 = i.uv_texcoord;
			float2 break24_g85 = uv16_g85;
			float inputline26_g85 = floor( 1.0 );
			float _NewLine1_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine1_arr, _NewLine1);
			float copiedline29_g85 = floor( _NewLine1_Instance );
			float count33_g85 = 16.0;
			float2 appendResult57_g85 = (float2(break24_g85.x , ( break24_g85.y + ( -( inputline26_g85 - copiedline29_g85 ) / count33_g85 ) )));
			float4 copiedcolor43_g85 = tex2D( _MainTex, appendResult57_g85 );
			float temp_output_18_0_g86 = ( 1.0 / count33_g85 );
			float temp_output_9_0_g85 = step( abs( ( ( ( 2.0 * uv16_g85.y ) + -temp_output_18_0_g86 ) - ( floor( inputline26_g85 ) * ( temp_output_18_0_g86 * 2.0 ) ) ) ) , temp_output_18_0_g86 );
			float4 temp_output_45_0_g85 = ( copiedcolor43_g85 * temp_output_9_0_g85 );
			float2 uv16_g87 = i.uv_texcoord;
			float2 break24_g87 = uv16_g87;
			float inputline26_g87 = floor( 2.0 );
			float _NewLine2_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine2_arr, _NewLine2);
			float copiedline29_g87 = floor( _NewLine2_Instance );
			float count33_g87 = 16.0;
			float2 appendResult57_g87 = (float2(break24_g87.x , ( break24_g87.y + ( -( inputline26_g87 - copiedline29_g87 ) / count33_g87 ) )));
			float4 copiedcolor43_g87 = tex2D( _MainTex, appendResult57_g87 );
			float temp_output_18_0_g88 = ( 1.0 / count33_g87 );
			float temp_output_9_0_g87 = step( abs( ( ( ( 2.0 * uv16_g87.y ) + -temp_output_18_0_g88 ) - ( floor( inputline26_g87 ) * ( temp_output_18_0_g88 * 2.0 ) ) ) ) , temp_output_18_0_g88 );
			float4 temp_output_45_0_g87 = ( copiedcolor43_g87 * temp_output_9_0_g87 );
			float2 uv16_g89 = i.uv_texcoord;
			float2 break24_g89 = uv16_g89;
			float inputline26_g89 = floor( 3.0 );
			float _NewLine3_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine3_arr, _NewLine3);
			float copiedline29_g89 = floor( _NewLine3_Instance );
			float count33_g89 = 16.0;
			float2 appendResult57_g89 = (float2(break24_g89.x , ( break24_g89.y + ( -( inputline26_g89 - copiedline29_g89 ) / count33_g89 ) )));
			float4 copiedcolor43_g89 = tex2D( _MainTex, appendResult57_g89 );
			float temp_output_18_0_g90 = ( 1.0 / count33_g89 );
			float temp_output_9_0_g89 = step( abs( ( ( ( 2.0 * uv16_g89.y ) + -temp_output_18_0_g90 ) - ( floor( inputline26_g89 ) * ( temp_output_18_0_g90 * 2.0 ) ) ) ) , temp_output_18_0_g90 );
			float4 temp_output_45_0_g89 = ( copiedcolor43_g89 * temp_output_9_0_g89 );
			float2 uv16_g91 = i.uv_texcoord;
			float2 break24_g91 = uv16_g91;
			float inputline26_g91 = floor( 4.0 );
			float _NewLine4_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine4_arr, _NewLine4);
			float copiedline29_g91 = floor( _NewLine4_Instance );
			float count33_g91 = 16.0;
			float2 appendResult57_g91 = (float2(break24_g91.x , ( break24_g91.y + ( -( inputline26_g91 - copiedline29_g91 ) / count33_g91 ) )));
			float4 copiedcolor43_g91 = tex2D( _MainTex, appendResult57_g91 );
			float temp_output_18_0_g92 = ( 1.0 / count33_g91 );
			float temp_output_9_0_g91 = step( abs( ( ( ( 2.0 * uv16_g91.y ) + -temp_output_18_0_g92 ) - ( floor( inputline26_g91 ) * ( temp_output_18_0_g92 * 2.0 ) ) ) ) , temp_output_18_0_g92 );
			float4 temp_output_45_0_g91 = ( copiedcolor43_g91 * temp_output_9_0_g91 );
			float2 uv16_g93 = i.uv_texcoord;
			float2 break24_g93 = uv16_g93;
			float inputline26_g93 = floor( 5.0 );
			float _NewLine5_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine5_arr, _NewLine5);
			float copiedline29_g93 = floor( _NewLine5_Instance );
			float count33_g93 = 16.0;
			float2 appendResult57_g93 = (float2(break24_g93.x , ( break24_g93.y + ( -( inputline26_g93 - copiedline29_g93 ) / count33_g93 ) )));
			float4 copiedcolor43_g93 = tex2D( _MainTex, appendResult57_g93 );
			float temp_output_18_0_g94 = ( 1.0 / count33_g93 );
			float temp_output_9_0_g93 = step( abs( ( ( ( 2.0 * uv16_g93.y ) + -temp_output_18_0_g94 ) - ( floor( inputline26_g93 ) * ( temp_output_18_0_g94 * 2.0 ) ) ) ) , temp_output_18_0_g94 );
			float4 temp_output_45_0_g93 = ( copiedcolor43_g93 * temp_output_9_0_g93 );
			float2 uv16_g95 = i.uv_texcoord;
			float2 break24_g95 = uv16_g95;
			float inputline26_g95 = floor( 6.0 );
			float _NewLine6_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine6_arr, _NewLine6);
			float copiedline29_g95 = floor( _NewLine6_Instance );
			float count33_g95 = 16.0;
			float2 appendResult57_g95 = (float2(break24_g95.x , ( break24_g95.y + ( -( inputline26_g95 - copiedline29_g95 ) / count33_g95 ) )));
			float4 copiedcolor43_g95 = tex2D( _MainTex, appendResult57_g95 );
			float temp_output_18_0_g96 = ( 1.0 / count33_g95 );
			float temp_output_9_0_g95 = step( abs( ( ( ( 2.0 * uv16_g95.y ) + -temp_output_18_0_g96 ) - ( floor( inputline26_g95 ) * ( temp_output_18_0_g96 * 2.0 ) ) ) ) , temp_output_18_0_g96 );
			float4 temp_output_45_0_g95 = ( copiedcolor43_g95 * temp_output_9_0_g95 );
			float2 uv16_g97 = i.uv_texcoord;
			float2 break24_g97 = uv16_g97;
			float inputline26_g97 = floor( 7.0 );
			float _NewLine7_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine7_arr, _NewLine7);
			float copiedline29_g97 = floor( _NewLine7_Instance );
			float count33_g97 = 16.0;
			float2 appendResult57_g97 = (float2(break24_g97.x , ( break24_g97.y + ( -( inputline26_g97 - copiedline29_g97 ) / count33_g97 ) )));
			float4 copiedcolor43_g97 = tex2D( _MainTex, appendResult57_g97 );
			float temp_output_18_0_g98 = ( 1.0 / count33_g97 );
			float temp_output_9_0_g97 = step( abs( ( ( ( 2.0 * uv16_g97.y ) + -temp_output_18_0_g98 ) - ( floor( inputline26_g97 ) * ( temp_output_18_0_g98 * 2.0 ) ) ) ) , temp_output_18_0_g98 );
			float4 temp_output_45_0_g97 = ( copiedcolor43_g97 * temp_output_9_0_g97 );
			float2 uv16_g99 = i.uv_texcoord;
			float2 break24_g99 = uv16_g99;
			float inputline26_g99 = floor( 8.0 );
			float _NewLine8_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine8_arr, _NewLine8);
			float copiedline29_g99 = floor( _NewLine8_Instance );
			float count33_g99 = 16.0;
			float2 appendResult57_g99 = (float2(break24_g99.x , ( break24_g99.y + ( -( inputline26_g99 - copiedline29_g99 ) / count33_g99 ) )));
			float4 copiedcolor43_g99 = tex2D( _MainTex, appendResult57_g99 );
			float temp_output_18_0_g100 = ( 1.0 / count33_g99 );
			float temp_output_9_0_g99 = step( abs( ( ( ( 2.0 * uv16_g99.y ) + -temp_output_18_0_g100 ) - ( floor( inputline26_g99 ) * ( temp_output_18_0_g100 * 2.0 ) ) ) ) , temp_output_18_0_g100 );
			float4 temp_output_45_0_g99 = ( copiedcolor43_g99 * temp_output_9_0_g99 );
			float2 uv16_g101 = i.uv_texcoord;
			float2 break24_g101 = uv16_g101;
			float inputline26_g101 = floor( 9.0 );
			float _NewLine9_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine9_arr, _NewLine9);
			float copiedline29_g101 = floor( _NewLine9_Instance );
			float count33_g101 = 16.0;
			float2 appendResult57_g101 = (float2(break24_g101.x , ( break24_g101.y + ( -( inputline26_g101 - copiedline29_g101 ) / count33_g101 ) )));
			float4 copiedcolor43_g101 = tex2D( _MainTex, appendResult57_g101 );
			float temp_output_18_0_g102 = ( 1.0 / count33_g101 );
			float temp_output_9_0_g101 = step( abs( ( ( ( 2.0 * uv16_g101.y ) + -temp_output_18_0_g102 ) - ( floor( inputline26_g101 ) * ( temp_output_18_0_g102 * 2.0 ) ) ) ) , temp_output_18_0_g102 );
			float4 temp_output_45_0_g101 = ( copiedcolor43_g101 * temp_output_9_0_g101 );
			float2 uv16_g103 = i.uv_texcoord;
			float2 break24_g103 = uv16_g103;
			float inputline26_g103 = floor( 10.0 );
			float _NewLine10_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine10_arr, _NewLine10);
			float copiedline29_g103 = floor( _NewLine10_Instance );
			float count33_g103 = 16.0;
			float2 appendResult57_g103 = (float2(break24_g103.x , ( break24_g103.y + ( -( inputline26_g103 - copiedline29_g103 ) / count33_g103 ) )));
			float4 copiedcolor43_g103 = tex2D( _MainTex, appendResult57_g103 );
			float temp_output_18_0_g104 = ( 1.0 / count33_g103 );
			float temp_output_9_0_g103 = step( abs( ( ( ( 2.0 * uv16_g103.y ) + -temp_output_18_0_g104 ) - ( floor( inputline26_g103 ) * ( temp_output_18_0_g104 * 2.0 ) ) ) ) , temp_output_18_0_g104 );
			float4 temp_output_45_0_g103 = ( copiedcolor43_g103 * temp_output_9_0_g103 );
			float2 uv16_g105 = i.uv_texcoord;
			float2 break24_g105 = uv16_g105;
			float inputline26_g105 = floor( 11.0 );
			float _NewLine11_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine11_arr, _NewLine11);
			float copiedline29_g105 = floor( _NewLine11_Instance );
			float count33_g105 = 16.0;
			float2 appendResult57_g105 = (float2(break24_g105.x , ( break24_g105.y + ( -( inputline26_g105 - copiedline29_g105 ) / count33_g105 ) )));
			float4 copiedcolor43_g105 = tex2D( _MainTex, appendResult57_g105 );
			float temp_output_18_0_g106 = ( 1.0 / count33_g105 );
			float temp_output_9_0_g105 = step( abs( ( ( ( 2.0 * uv16_g105.y ) + -temp_output_18_0_g106 ) - ( floor( inputline26_g105 ) * ( temp_output_18_0_g106 * 2.0 ) ) ) ) , temp_output_18_0_g106 );
			float4 temp_output_45_0_g105 = ( copiedcolor43_g105 * temp_output_9_0_g105 );
			float2 uv16_g107 = i.uv_texcoord;
			float2 break24_g107 = uv16_g107;
			float inputline26_g107 = floor( 12.0 );
			float _NewLine12_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine12_arr, _NewLine12);
			float copiedline29_g107 = floor( _NewLine12_Instance );
			float count33_g107 = 16.0;
			float2 appendResult57_g107 = (float2(break24_g107.x , ( break24_g107.y + ( -( inputline26_g107 - copiedline29_g107 ) / count33_g107 ) )));
			float4 copiedcolor43_g107 = tex2D( _MainTex, appendResult57_g107 );
			float temp_output_18_0_g108 = ( 1.0 / count33_g107 );
			float temp_output_9_0_g107 = step( abs( ( ( ( 2.0 * uv16_g107.y ) + -temp_output_18_0_g108 ) - ( floor( inputline26_g107 ) * ( temp_output_18_0_g108 * 2.0 ) ) ) ) , temp_output_18_0_g108 );
			float4 temp_output_45_0_g107 = ( copiedcolor43_g107 * temp_output_9_0_g107 );
			float2 uv16_g109 = i.uv_texcoord;
			float2 break24_g109 = uv16_g109;
			float inputline26_g109 = floor( 13.0 );
			float _NewLine13_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine13_arr, _NewLine13);
			float copiedline29_g109 = floor( _NewLine13_Instance );
			float count33_g109 = 16.0;
			float2 appendResult57_g109 = (float2(break24_g109.x , ( break24_g109.y + ( -( inputline26_g109 - copiedline29_g109 ) / count33_g109 ) )));
			float4 copiedcolor43_g109 = tex2D( _MainTex, appendResult57_g109 );
			float temp_output_18_0_g110 = ( 1.0 / count33_g109 );
			float temp_output_9_0_g109 = step( abs( ( ( ( 2.0 * uv16_g109.y ) + -temp_output_18_0_g110 ) - ( floor( inputline26_g109 ) * ( temp_output_18_0_g110 * 2.0 ) ) ) ) , temp_output_18_0_g110 );
			float4 temp_output_45_0_g109 = ( copiedcolor43_g109 * temp_output_9_0_g109 );
			float2 uv16_g330 = i.uv_texcoord;
			float2 break24_g330 = uv16_g330;
			float inputline26_g330 = floor( 14.0 );
			float _NewLine14_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine14_arr, _NewLine14);
			float copiedline29_g330 = floor( _NewLine14_Instance );
			float count33_g330 = 16.0;
			float2 appendResult57_g330 = (float2(break24_g330.x , ( break24_g330.y + ( -( inputline26_g330 - copiedline29_g330 ) / count33_g330 ) )));
			float4 copiedcolor43_g330 = tex2D( _MainTex, appendResult57_g330 );
			float temp_output_18_0_g331 = ( 1.0 / count33_g330 );
			float temp_output_9_0_g330 = step( abs( ( ( ( 2.0 * uv16_g330.y ) + -temp_output_18_0_g331 ) - ( floor( inputline26_g330 ) * ( temp_output_18_0_g331 * 2.0 ) ) ) ) , temp_output_18_0_g331 );
			float4 temp_output_45_0_g330 = ( copiedcolor43_g330 * temp_output_9_0_g330 );
			float2 uv16_g333 = i.uv_texcoord;
			float2 break24_g333 = uv16_g333;
			float inputline26_g333 = floor( 15.0 );
			float _NewLine15_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine15_arr, _NewLine15);
			float copiedline29_g333 = floor( _NewLine15_Instance );
			float count33_g333 = 16.0;
			float2 appendResult57_g333 = (float2(break24_g333.x , ( break24_g333.y + ( -( inputline26_g333 - copiedline29_g333 ) / count33_g333 ) )));
			float4 copiedcolor43_g333 = tex2D( _MainTex, appendResult57_g333 );
			float temp_output_18_0_g334 = ( 1.0 / count33_g333 );
			float temp_output_9_0_g333 = step( abs( ( ( ( 2.0 * uv16_g333.y ) + -temp_output_18_0_g334 ) - ( floor( inputline26_g333 ) * ( temp_output_18_0_g334 * 2.0 ) ) ) ) , temp_output_18_0_g334 );
			float4 temp_output_45_0_g333 = ( copiedcolor43_g333 * temp_output_9_0_g333 );
			#ifdef _SWAPTEXTURE_ON
				float4 staticSwitch538 = ( ( ( ( ( ( ( ( ( ( ( ( ( ( ( temp_output_45_0_g83 + temp_output_45_0_g85 ) + temp_output_45_0_g87 ) + temp_output_45_0_g89 ) + temp_output_45_0_g91 ) + temp_output_45_0_g93 ) + temp_output_45_0_g95 ) + temp_output_45_0_g97 ) + temp_output_45_0_g99 ) + temp_output_45_0_g101 ) + temp_output_45_0_g103 ) + temp_output_45_0_g105 ) + temp_output_45_0_g107 ) + temp_output_45_0_g109 ) + temp_output_45_0_g330 ) + temp_output_45_0_g333 );
			#else
				float4 staticSwitch538 = tex2D( _MainTex, UV854 );
			#endif
			float4 ProcessedTexture423 = staticSwitch538;
			float4 _Color_Instance = UNITY_ACCESS_INSTANCED_PROP(_Color_arr, _Color);
			float4 Color183 = ( ProcessedTexture423 * _Color_Instance );
			float4 _ShadowColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_ShadowColor_arr, _ShadowColor);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				float4 staticSwitch1005 = Global_Shadow_Color;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				float4 staticSwitch1005 = _ShadowColor_Instance;
			#else
				float4 staticSwitch1005 = Global_Shadow_Color;
			#endif
			float4 ShadowColor85 = staticSwitch1005;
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
			float dotResult2_g551 = dot( ase_worldlightDir , ase_normWorldNormal );
			float temp_output_21_0_g551 = ( RampThreshold316 + dotResult2_g551 );
			float clampResult19_g551 = clamp( temp_output_21_0_g551 , 0.0 , 1.0 );
			float saferPower20_g551 = abs( clampResult19_g551 );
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
			float temp_output_122_0_g549 = ExtraShadowIntensity313;
			float lerpResult14_g551 = lerp( 1.0 , ase_lightAtten , temp_output_122_0_g549);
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
			float temp_output_93_0_g549 = ShadowAmount314;
			float4 lerpResult9_g551 = lerp( Color183 , ShadowColor85 , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g551 , RampSmooth315 ) ) * ( lerpResult14_g551 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * temp_output_93_0_g549 ));
			float dotResult31_g551 = dot( float3(0,1,0) , ase_normWorldNormal );
			float3 appendResult41_g551 = (float3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			float dotResult49_g551 = dot( float3(0,-1,0) , ase_normWorldNormal );
			float3 appendResult54_g551 = (float3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			float4 Diffuse133_g549 = saturate( ( ( lerpResult9_g551 + float4( ( saturate( ( ( dotResult31_g551 * 0.5 ) + 0.5 ) ) * ( appendResult41_g551 * Global_Sky_Color.a ) ) , 0.0 ) ) + float4( ( saturate( ( ( dotResult49_g551 * 0.5 ) + 0.5 ) ) * ( appendResult54_g551 * Global_Ground_Color.a ) ) , 0.0 ) ) );
			float4 RimColor269 = ProcessedTexture423;
			float4 RimColor177_g549 = RimColor269;
			float3 ase_worldViewDir = normalize( UnityWorldSpaceViewDir( ase_worldPos ) );
			float _RimThreshold_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimThreshold_arr, _RimThreshold);
			float RimScale309 = _RimThreshold_Instance;
			float Shadows134_g549 = temp_output_21_0_g551;
			float _RimShadowOffset_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowOffset_arr, _RimShadowOffset);
			float RimShadowOffset754 = _RimShadowOffset_Instance;
			float saferPower37_g550 = abs( min( 0.0 , ( Shadows134_g549 + -RimShadowOffset754 ) ) );
			float _RimShadowPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowPower_arr, _RimShadowPower);
			float RimShadowPower755 = _RimShadowPower_Instance;
			float _RimPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimPower_arr, _RimPower);
			float RimPower752 = _RimPower_Instance;
			float fresnelNdotV6_g550 = dot( ase_worldNormal, ase_worldViewDir );
			float fresnelNode6_g550 = ( 0.0 + ( RimScale309 + ( 1.0 - pow( saferPower37_g550 , RimShadowPower755 ) ) ) * pow( max( 1.0 - fresnelNdotV6_g550 , 0.0001 ), RimPower752 ) );
			float _RimSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimSmoothness_arr, _RimSmoothness);
			float RimSmoothness753 = _RimSmoothness_Instance;
			float lerpResult18_g550 = lerp( step( 0.01 , fresnelNode6_g550 ) , abs( fresnelNode6_g550 ) , RimSmoothness753);
			float ExtraShadowIntensity132_g549 = temp_output_122_0_g549;
			float lerpResult45_g550 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g549);
			float4 Rim157_g549 = ( ( ( lerpResult18_g550 * float4( 1,1,1,1 ) ) * lerpResult45_g550 ) * 1.0 );
			float _RimIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimIntensity_arr, _RimIntensity);
			float RimIntensity756 = _RimIntensity_Instance;
			float RimIntensity178_g549 = RimIntensity756;
			float4 temp_output_162_0_g549 = ( Diffuse133_g549 + ( ( RimColor177_g549 * Rim157_g549 ) * RimIntensity178_g549 ) );
			float4 lerpResult173_g549 = lerp( Diffuse133_g549 , ( ( Diffuse133_g549 * ( 1.0 - Rim157_g549 ) ) + ( Rim157_g549 * RimColor177_g549 ) ) , RimIntensity178_g549);
			float _RimOperationAdd_Blend_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimOperationAdd_Blend_arr, _RimOperationAdd_Blend);
			float RimOperation757 = _RimOperationAdd_Blend_Instance;
			float4 lerpResult167_g549 = lerp( temp_output_162_0_g549 , lerpResult173_g549 , RimOperation757);
			float3 temp_cast_3 = (0.01).xxx;
			float3 ase_vertex3Pos = mul( unity_WorldToObject, float4( i.worldPos , 1 ) );
			float4 appendResult6_g552 = (float4(ase_vertex3Pos.x , ase_vertex3Pos.y , ase_vertex3Pos.z , 1.0));
			float3 worldSpaceViewDir4_g552 = WorldSpaceViewDir( appendResult6_g552 );
			float3 normalizeResult16_g552 = normalize( worldSpaceViewDir4_g552 );
			float dotResult1_g552 = dot( normalizeResult16_g552 , reflect( -ase_worldlightDir , ase_normWorldNormal ) );
			float _SpecularDistance_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularDistance_arr, _SpecularDistance);
			float SpecularDistance312 = _SpecularDistance_Instance;
			float _SpecularPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularPower_arr, _SpecularPower);
			float SpecularPower311 = _SpecularPower_Instance;
			float3 temp_output_27_0_g552 = ( ase_lightColor.rgb * ase_lightColor.a * pow( saturate( ( max( dotResult1_g552 , 0.0 ) + SpecularDistance312 ) ) , SpecularPower311 ) );
			float _SpecularSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularSmoothness_arr, _SpecularSmoothness);
			float SpecularSmoothness735 = _SpecularSmoothness_Instance;
			float3 lerpResult30_g552 = lerp( step( temp_cast_3 , temp_output_27_0_g552 ) , temp_output_27_0_g552 , SpecularSmoothness735);
			float _SpecularIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularIntensity_arr, _SpecularIntensity);
			float SpecularIntensity310 = _SpecularIntensity_Instance;
			float lerpResult35_g552 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g549);
			float ShadowIntensity131_g549 = temp_output_93_0_g549;
			float4 SpecularColor208 = ProcessedTexture423;
			float4 Specular144_g549 = saturate( ( float4( ( ( lerpResult30_g552 * SpecularIntensity310 ) * ( lerpResult35_g552 * ( 1.0 - ShadowIntensity131_g549 ) ) ) , 0.0 ) * SpecularColor208 ) );
			float4 BasicShading377 = saturate( ( lerpResult167_g549 + Specular144_g549 ) );
			float dotResult2_g553 = dot( ase_worldlightDir , ase_normWorldNormal );
			float temp_output_21_0_g553 = ( RampThreshold316 + dotResult2_g553 );
			float clampResult19_g553 = clamp( temp_output_21_0_g553 , 0.0 , 1.0 );
			float saferPower20_g553 = abs( clampResult19_g553 );
			float lerpResult14_g553 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity313);
			float4 lerpResult9_g553 = lerp( Color183 , ShadowColor85 , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g553 , RampSmooth315 ) ) * ( lerpResult14_g553 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * ShadowAmount314 ));
			float dotResult31_g553 = dot( float3(0,1,0) , ase_normWorldNormal );
			float3 appendResult41_g553 = (float3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			float dotResult49_g553 = dot( float3(0,-1,0) , ase_normWorldNormal );
			float3 appendResult54_g553 = (float3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			float4 LiteShading376 = saturate( ( ( lerpResult9_g553 + float4( ( saturate( ( ( dotResult31_g553 * 0.5 ) + 0.5 ) ) * ( appendResult41_g553 * Global_Sky_Color.a ) ) , 0.0 ) ) + float4( ( saturate( ( ( dotResult49_g553 * 0.5 ) + 0.5 ) ) * ( appendResult54_g553 * Global_Ground_Color.a ) ) , 0.0 ) ) );
			float4 UnlitShading373 = Color183;
			float _HighlightScale_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightScale_arr, _HighlightScale);
			float _HighlightPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightPower_arr, _HighlightPower);
			float fresnelNdotV773 = dot( ase_worldNormal, ase_worldViewDir );
			float fresnelNode773 = ( 0.0 + _HighlightScale_Instance * pow( max( 1.0 - fresnelNdotV773 , 0.0001 ), _HighlightPower_Instance ) );
			float Highlight771 = saturate( fresnelNode773 );
			float4 _HighlightColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightColor_arr, _HighlightColor);
			float _HighlightContrast_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightContrast_arr, _HighlightContrast);
			float2 appendResult781 = (float2(ase_vertex3Pos.x , ase_vertex3Pos.y));
			float _HighlightTiling_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightTiling_arr, _HighlightTiling);
			float _HighlightRotation_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightRotation_arr, _HighlightRotation);
			float cos780 = cos( radians( _HighlightRotation_Instance ) );
			float sin780 = sin( radians( _HighlightRotation_Instance ) );
			float2 rotator780 = mul( ( appendResult781 * _HighlightTiling_Instance ) - float2( 0,0 ) , float2x2( cos780 , -sin780 , sin780 , cos780 )) + float2( 0,0 );
			float _HighlightSpeed_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightSpeed_arr, _HighlightSpeed);
			float mulTime786 = _Time.y * _HighlightSpeed_Instance;
			float GradientTime834 = ( rotator780.y + mulTime786 );
			float3 hsvTorgb3_g329 = HSVToRGB( float3(GradientTime834,1.0,1.0) );
			float4 temp_output_1_0_g335 = saturate( ( ( ( _HighlightContrast_Instance * ( float4( hsvTorgb3_g329 , 0.0 ) + -0.5 ) ) + 0.5 ) + 0.0 ) );
			float dotResult7_g335 = dot( temp_output_1_0_g335 , float4( float3(0.299,0.587,0.114) , 0.0 ) );
			float4 temp_cast_9 = (dotResult7_g335).xxxx;
			float _HighlightSaturation_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightSaturation_arr, _HighlightSaturation);
			float4 lerpResult9_g335 = lerp( temp_cast_9 , temp_output_1_0_g335 , _HighlightSaturation_Instance);
			float3 gammaToLinear796 = GammaToLinearSpace( saturate( lerpResult9_g335 ).rgb );
			float4 temp_output_7_0_g336 = float4( gammaToLinear796 , 0.0 );
			float3 linearToGamma3_g336 = LinearToGammaSpace( temp_output_7_0_g336.rgb );
			float _HighlightGamma_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightGamma_arr, _HighlightGamma);
			float4 lerpResult1_g336 = lerp( temp_output_7_0_g336 , float4( linearToGamma3_g336 , 0.0 ) , _HighlightGamma_Instance);
			float4 break851 = saturate( lerpResult1_g336 );
			float4 appendResult850 = (float4(break851.r , break851.g , break851.b , 1.0));
			float4 Rainbow826 = appendResult850;
			float2 appendResult844 = (float2(0.0 , GradientTime834));
			float4 GradientColor836 = tex2D( _HighlightGradient, appendResult844 );
			#if defined(_HIGHLIGHTTYPE_SINGLECOLOR)
				float4 staticSwitch801 = _HighlightColor_Instance;
			#elif defined(_HIGHLIGHTTYPE_RAINBOW)
				float4 staticSwitch801 = Rainbow826;
			#elif defined(_HIGHLIGHTTYPE_CUSTOMGRADIENT)
				float4 staticSwitch801 = GradientColor836;
			#else
				float4 staticSwitch801 = _HighlightColor_Instance;
			#endif
			float4 HighlightColor803 = staticSwitch801;
			float _HighlightValue_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightValue_arr, _HighlightValue);
			float temp_output_845_0 = ( _HighlightValue_Instance * HighlightColor803.a );
			float4 lerpResult770 = lerp( BasicShading377 , ( BasicShading377 + ( Highlight771 * HighlightColor803 ) ) , temp_output_845_0);
			float4 lerpResult816 = lerp( BasicShading377 , ( ( BasicShading377 * ( 1.0 - Highlight771 ) ) + ( Highlight771 * HighlightColor803 ) ) , temp_output_845_0);
			float _HighlightOperation_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightOperation_arr, _HighlightOperation);
			float4 lerpResult804 = lerp( lerpResult770 , lerpResult816 , _HighlightOperation_Instance);
			float4 AdvancedShading303 = saturate( lerpResult804 );
			#if defined(_SHADING_BASIC)
				float4 staticSwitch302 = BasicShading377;
			#elif defined(_SHADING_LITE)
				float4 staticSwitch302 = LiteShading376;
			#elif defined(_SHADING_UNLIT)
				float4 staticSwitch302 = UnlitShading373;
			#elif defined(_SHADING_ADVANCED)
				float4 staticSwitch302 = AdvancedShading303;
			#else
				float4 staticSwitch302 = BasicShading377;
			#endif
			float4 Shading497 = staticSwitch302;
			float3 gammaToLinear452 = GammaToLinearSpace( Shading497.rgb );
			float3 hsvTorgb2_g535 = RGBToHSV( float4( gammaToLinear452 , 0.0 ).rgb );
			float3 hsvTorgb3_g535 = HSVToRGB( float3(( HueShift288 + hsvTorgb2_g535.x ),hsvTorgb2_g535.y,hsvTorgb2_g535.z) );
			float _Brightness_Instance = UNITY_ACCESS_INSTANCED_PROP(_Brightness_arr, _Brightness);
			float Brightness306 = ( Global_Brightness + _Brightness_Instance );
			float4 temp_output_1_0_g537 = saturate( ( ( ( Contrast439 * ( float4( hsvTorgb3_g535 , 0.0 ) + -0.5 ) ) + 0.5 ) + Brightness306 ) );
			float dotResult7_g537 = dot( temp_output_1_0_g537 , float4( float3(0.299,0.587,0.114) , 0.0 ) );
			float4 temp_cast_22 = (dotResult7_g537).xxxx;
			float _Saturation_Instance = UNITY_ACCESS_INSTANCED_PROP(_Saturation_arr, _Saturation);
			float Saturation307 = ( Global_Saturation * _Saturation_Instance );
			float4 lerpResult9_g537 = lerp( temp_cast_22 , temp_output_1_0_g537 , Saturation307);
			float4 temp_output_7_0_g538 = saturate( lerpResult9_g537 );
			float3 linearToGamma3_g538 = LinearToGammaSpace( temp_output_7_0_g538.rgb );
			float _Gamma_Instance = UNITY_ACCESS_INSTANCED_PROP(_Gamma_arr, _Gamma);
			float Gamma459 = ( Global_Gamma * _Gamma_Instance );
			float4 lerpResult1_g538 = lerp( temp_output_7_0_g538 , float4( linearToGamma3_g538 , 0.0 ) , Gamma459);
			c.rgb = saturate( lerpResult1_g538 ).rgb;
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
			float3 ase_worldPos = i.worldPos;
			float temp_output_5_0_g554 = 1.0;
			float mulTime9_g554 = _Time.y * temp_output_5_0_g554;
			float3 break1033 = ( ( ase_worldPos * 0.1 ) + ( ( 1.0 - (( _Debug )?( mulTime9_g554 ):( ( Global_UnscaledTime * temp_output_5_0_g554 ) )) ) * 0.5 ) );
			float2 appendResult1035 = (float2(break1033.x , break1033.z));
			float4 lerpResult1031 = lerp( float4( 0,0,0,0 ) , ( tex2D( _WhiteAlphaGradient, appendResult1035 ).a * _PowerColor ) , _Power);
			o.Emission = lerpResult1031.rgb;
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
Node;AmplifyShaderEditor.CommentaryNode;612;-1075.12,-4880.376;Inherit;False;3507.149;3035.666;Comment;70;54;532;539;484;535;533;563;564;537;540;542;565;595;541;548;596;566;549;550;547;597;567;551;598;568;553;552;554;599;569;572;600;570;573;601;571;587;574;575;588;602;577;576;603;578;589;590;581;580;604;582;579;591;605;592;585;606;583;584;586;607;593;594;608;610;609;611;538;423;869;Texture Processing;1,1,1,1;0;0
Node;AmplifyShaderEditor.TexturePropertyNode;54;-921.9117,-4830.376;Inherit;True;Property;_MainTex;MainTex;25;1;[NoScaleOffset];Create;True;0;0;0;False;0;False;None;None;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.RegisterLocalVarNode;532;-666.8172,-4821.192;Inherit;False;MainTexture;-1;True;1;0;SAMPLER2D;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.GetLocalVarNode;535;-916.4851,-4439.137;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.GetLocalVarNode;533;-919.988,-4601.185;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;484;-1008.314,-4520.281;Inherit;False;InstancedProperty;_NewLine0;New Line 0;5;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;0;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;539;-1008.259,-4362.363;Inherit;False;InstancedProperty;_NewLine1;New Line 1;6;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;1;1;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;563;-675.7762,-4603.065;Inherit;False;CopyLine;-1;;83;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;0;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.GetLocalVarNode;537;-920.4851,-4272.137;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;564;-674.3807,-4435.46;Inherit;False;CopyLine;-1;;85;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;1;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;540;-1010.835,-4195.787;Inherit;False;InstancedProperty;_NewLine2;New Line 2;7;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;2;2;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;565;-675.3807,-4272.46;Inherit;False;CopyLine;-1;;87;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;2;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;595;-393.5229,-4438.268;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;541;-1015.835,-4028.786;Inherit;False;InstancedProperty;_NewLine3;New Line 3;8;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;3;3;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;542;-928.8352,-4113.786;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;549;-1007.838,-3844.809;Inherit;False;InstancedProperty;_NewLine4;New Line 4;9;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;4;4;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;596;-241.2249,-4271.174;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;566;-680.3807,-4105.458;Inherit;False;CopyLine;-1;;89;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;3;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.GetLocalVarNode;548;-922.512,-3922.713;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;567;-678.2994,-3921.593;Inherit;False;CopyLine;-1;;91;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;4;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.GetLocalVarNode;547;-919.009,-3757.665;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;550;-1008.059,-3674.315;Inherit;False;InstancedProperty;_NewLine5;New Line 5;10;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;5;5;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;597;-104.2247,-4102.585;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;568;-676.9044,-3753.988;Inherit;False;CopyLine;-1;;93;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;5;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;551;-1014.359,-3515.313;Inherit;False;InstancedProperty;_NewLine6;New Line 6;11;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;6;6;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;553;-923.009,-3590.663;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.CommentaryNode;839;-3385.065,1758.26;Inherit;False;1617.297;505.4969;;12;779;781;791;782;783;790;780;802;786;785;787;834;Gradient Time;1,1,1,1;0;0
Node;AmplifyShaderEditor.SimpleAddOpNode;598;39.34403,-3910.452;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.PosVertexDataNode;779;-3335.065,1808.26;Inherit;False;0;0;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.FunctionNode;569;-677.9044,-3590.986;Inherit;False;CopyLine;-1;;95;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;6;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;599;185.532,-3748.978;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;554;-931.3591,-3432.313;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;552;-1017.259,-3341.311;Inherit;False;InstancedProperty;_NewLine7;New Line 7;12;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;7;7;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;573;-1014.599,-3152.004;Inherit;False;InstancedProperty;_NewLine8;New Line 8;13;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;8;8;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;782;-3099.065,2126.261;Inherit;False;InstancedProperty;_HighlightRotation;Highlight Rotation;52;0;Create;True;0;0;0;False;2;ShowOnlyIf(Advanced);ShowIf(CustomGradient, Rainbow);False;228.7059;228.7059;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;572;-925.2729,-3231.908;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;570;-680.9044,-3422.985;Inherit;False;CopyLine;-1;;97;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;7;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;600;337.151,-3576.533;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;791;-3198.08,1982.871;Inherit;False;InstancedProperty;_HighlightTiling;Highlight Tiling;53;0;Create;True;0;0;0;False;2;ShowOnlyIf(Advanced);ShowIf(CustomGradient, Rainbow);False;1;1;0;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;865;-4891.037,-750.601;Inherit;False;1830.298;573.3252;Comment;11;858;861;864;862;863;860;854;855;866;867;868;UV;1,1,1,1;0;0
Node;AmplifyShaderEditor.DynamicAppendNode;781;-3076.065,1841.26;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;601;504.5777,-3427.406;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;790;-2839.979,1841.346;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;571;-921.77,-3066.859;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;574;-1015.12,-2988.511;Inherit;False;InstancedProperty;_NewLine9;New Line 9;14;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;9;9;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.RadiansOpNode;783;-2829.166,2014.785;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;587;-681.0611,-3230.789;Inherit;False;CopyLine;-1;;99;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;8;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;802;-2759.944,2147.757;Inherit;False;InstancedProperty;_HighlightSpeed;Highlight Speed;51;0;Create;True;0;0;0;False;3;ShowOnlyIf(Advanced);ShowIf(CustomGradient, Rainbow);Space;False;0;0;-5;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;780;-2665.166,1882.784;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;602;645.0551,-3243.417;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;577;-925.77,-2899.86;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;575;-1018.696,-2820.511;Inherit;False;InstancedProperty;_NewLine10;New Line 10;15;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;10;10;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;588;-679.6656,-3063.184;Inherit;False;CopyLine;-1;;101;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;9;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;603;786.3149,-3074.52;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;578;-934.1201,-2741.51;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;589;-680.6656,-2900.184;Inherit;False;CopyLine;-1;;103;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;10;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.BreakToComponentsNode;785;-2469.166,1884.784;Inherit;False;FLOAT2;1;0;FLOAT2;0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.SimpleTimeNode;786;-2401.064,2064.26;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;576;-1025.12,-2647.51;Inherit;False;InstancedProperty;_NewLine11;New Line 11;16;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;11;11;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;580;-927.7968,-2550.437;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;590;-685.6656,-2732.183;Inherit;False;CopyLine;-1;;105;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;11;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;604;920.3215,-2910.503;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;581;-1019.123,-2468.533;Inherit;False;InstancedProperty;_NewLine12;New Line 12;17;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;12;12;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;787;-2141.524,1936.261;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;579;-924.2939,-2385.389;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;582;-1016.644,-2305.04;Inherit;False;InstancedProperty;_NewLine13;New Line 13;18;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;13;13;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;605;1067.434,-2773.694;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;591;-683.5843,-2549.317;Inherit;False;CopyLine;-1;;107;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;12;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.LerpOp;862;-3780.037,-580.2758;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;828;-1748.159,1752.801;Inherit;False;2857.46;568.3384;Comment;12;851;826;850;798;795;796;799;800;778;797;833;877;Rainbow;1,1,1,1;0;0
Node;AmplifyShaderEditor.TexCoordVertexDataNode;855;-3819.037,-700.2758;Inherit;False;0;2;0;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;834;-1991.768,1939.472;Inherit;False;GradientTime;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;583;-1017.644,-2138.038;Inherit;False;InstancedProperty;_NewLine14;New Line 14;19;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;14;14;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;606;1202.656,-2585.808;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;833;-1675.658,1818.405;Inherit;False;834;GradientTime;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;585;-928.2939,-2218.387;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;592;-682.1893,-2381.712;Inherit;False;CopyLine;-1;;109;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;13;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;584;-1024.644,-1978.035;Inherit;False;InstancedProperty;_NewLine15;New Line 15;20;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;15;15;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;778;-1294.759,1836.851;Inherit;False;Simple HUE;-1;;329;32abb5f0db087604486c2db83a2e817a;0;1;1;FLOAT;0;False;4;FLOAT3;6;FLOAT;7;FLOAT;5;FLOAT;8
Node;AmplifyShaderEditor.FunctionNode;593;-683.1893,-2218.71;Inherit;False;CopyLine;-1;;330;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;14;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;797;-1391.072,2008.314;Inherit;False;InstancedProperty;_HighlightContrast;Highlight Contrast;54;0;Create;True;0;0;0;False;3;ShowOnlyIf(Rainbow);ShowIf(Advanced);Space;False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;607;1319.373,-2386.534;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;854;-3271.739,-695.601;Inherit;False;UV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;586;-936.644,-2060.038;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;800;-969.1697,2010.484;Inherit;False;InstancedProperty;_HighlightSaturation;Highlight Saturation;55;0;Create;True;0;0;0;False;2;ShowOnlyIf(Rainbow);ShowIf(Advanced);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;610;1370.906,-2574.854;Inherit;False;532;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;877;-985.174,1846.838;Inherit;False;ContrastAndBrightness;-1;;332;724e85c55bc653742b4bde12565a05c1;0;3;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;6;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;869;1362.24,-2479.764;Inherit;False;854;UV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.FunctionNode;594;-688.1893,-2051.71;Inherit;False;CopyLine;-1;;333;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;15;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;608;1419.01,-2249.89;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;799;-554.2717,1846.008;Inherit;False;SaturateColor;-1;;335;e43b9161afcb39847ad151c18bc15089;0;2;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;609;1542.844,-2056.31;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;611;1586.79,-2355.095;Inherit;True;Property;_TextureSample2;Texture Sample 2;40;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;798;-529.1738,2002.838;Inherit;False;InstancedProperty;_HighlightGamma;Highlight Gamma;56;0;Create;True;0;0;0;False;2;ShowOnlyIf(Rainbow);ShowIf(Advanced);False;1;1;-2;4;0;1;FLOAT;0
Node;AmplifyShaderEditor.GammaToLinearNode;796;-211.1741,1854.838;Inherit;False;0;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CommentaryNode;838;-1739.632,2356.333;Inherit;False;1010.77;324.4797;;4;836;842;844;843;Custom Gradient;1,1,1,1;0;0
Node;AmplifyShaderEditor.FunctionNode;795;56.20151,1864.335;Inherit;False;GammaCorrection;-1;;336;2496b24f9fa761046bab208002f25f7b;0;2;7;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;330;-3045.963,-4019.513;Inherit;False;1102.857;3847.522;Comment;56;459;307;468;469;465;306;449;439;464;463;288;196;467;462;299;466;287;438;312;311;316;315;753;313;735;752;754;310;309;314;403;404;407;409;219;731;405;402;68;732;659;271;406;200;300;722;408;214;730;70;624;658;172;755;757;756;Properties;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;304;-1890.666,-2981.206;Inherit;False;800.0709;1211.515;Comment;14;269;1013;267;86;207;1006;85;1005;208;183;297;424;57;1014;Colors;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;423;2189.029,-2068.879;Inherit;False;ProcessedTexture;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;843;-1686.106,2486.929;Inherit;False;834;GradientTime;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.BreakToComponentsNode;851;356.9172,1878.324;Inherit;False;COLOR;1;0;COLOR;0,0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.CommentaryNode;331;1206.112,80.25417;Inherit;False;1907.702;1606.848;Comment;32;303;767;769;770;772;777;804;805;806;807;808;810;811;814;815;816;812;813;775;774;773;818;771;827;768;801;803;837;845;847;848;853;Highlight (Advanced);1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;300;-2975.105,-3190.381;Inherit;False;InstancedProperty;_CastedShadowIntensity;Casted Shadow Intensity;29;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;406;-2985.704,-3516.158;Inherit;False;Global;Global_ShadowIntensity;Global_ShadowIntensity;7;0;Create;True;0;0;0;False;0;False;1;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;172;-2981.657,-3868.512;Inherit;False;InstancedProperty;_RampThreshold;Ramp Threshold;27;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;402;-2980.906,-3952.046;Inherit;False;Global;Global_RampThreshold;Global_RampThreshold;18;0;Create;True;0;0;0;False;0;False;0;0.195;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;214;-2984.229,-3406.875;Inherit;False;InstancedProperty;_ShadowIntensity;Shadow Intensity;30;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;408;-2970.704,-3288.158;Inherit;False;Global;Global_CastedShadowIntensity;Global_CastedShadowIntensity;6;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic, Lite);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;57;-1860.997,-2797.02;Inherit;False;InstancedProperty;_Color;Color;24;0;Create;True;0;0;0;False;2;Header(Color);Space;False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;844;-1487.106,2468.929;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;424;-1844.901,-2890.545;Inherit;False;423;ProcessedTexture;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;200;-2980.617,-3631.971;Inherit;False;InstancedProperty;_RampSmooth;Ramp Smooth;28;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;405;-2984.748,-3738.878;Inherit;False;Global;Global_RampSmooth;Global_RampSmooth;5;0;Create;True;0;0;0;False;0;False;1;0.83;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;409;-2614,-3253.158;Inherit;False;Property;_Keyword0;Keyword 0;3;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;850;542.5173,1880.124;Inherit;False;COLOR;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;407;-2610.704,-3486.158;Inherit;False;Property;_Keyword0;Keyword 0;3;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;404;-2613.748,-3681.878;Inherit;False;Property;_Keyword0;Keyword 0;3;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;297;-1526.979,-2867.664;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;403;-2599.438,-3931.949;Inherit;False;Property;_GlobalSettings;GlobalSettings;3;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;2;Default;Override;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;842;-1317.094,2424.883;Inherit;True;Property;_HighlightGradient;Highlight Gradient;47;1;[NoScaleOffset];Create;True;0;0;0;False;2;ShowIf(Advanced);ShowOnlyIf(CustomGradient);False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;313;-2327.031,-3250.995;Inherit;False;ExtraShadowIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;735;-2322.371,-2631.221;Inherit;False;SpecularSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;316;-2309.631,-3919.835;Inherit;False;RampThreshold;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;754;-2327.534,-1736.564;Inherit;False;RimShadowOffset;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;311;-2311.14,-2823.754;Inherit;False;SpecularPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;183;-1353.418,-2867.267;Inherit;False;Color;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;757;-2342.768,-1205.653;Inherit;False;RimOperation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;310;-2316.473,-2439.094;Inherit;False;SpecularIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;756;-2333.769,-1389.654;Inherit;False;RimIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;752;-2296.534,-2048.564;Inherit;False;RimPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;826;698.6415,1872.883;Inherit;False;Rainbow;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;836;-953.9485,2427.266;Inherit;False;GradientColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;755;-2342.769,-1573.654;Inherit;False;RimShadowPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;753;-2324.534,-1893.564;Inherit;False;RimSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;315;-2312.938,-3687.069;Inherit;False;RampSmooth;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;309;-2326.317,-2263.604;Inherit;False;RimScale;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;314;-2313.448,-3484.045;Inherit;False;ShadowAmount;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;312;-2317.308,-3018.945;Inherit;False;SpecularDistance;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;366;-29.79239,92.15618;Inherit;False;1184.746;1609.385;;20;377;652;359;353;351;352;357;356;350;653;355;354;358;758;760;761;762;763;764;765;Basic Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;348;-2999.116,66.81888;Inherit;False;1191.992;762.0909;Comment;7;376;338;337;336;335;334;333;Lite Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;335;-2880.915,357.6816;Inherit;False;316;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;337;-2889.915,509.6816;Inherit;False;314;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;375;-3937.007,183.7775;Inherit;False;873.0525;350.1234;Comment;2;368;373;Unlit Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;338;-2917.915,591.6817;Inherit;False;313;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;334;-2863.483,272.3896;Inherit;False;85;ShadowColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;333;-2853.377,183.1189;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;336;-2871.915,435.6817;Inherit;False;315;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;368;-3841.156,313.7775;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;376;-2127.278,301.3831;Inherit;False;LiteShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;373;-3413.954,313.6406;Inherit;False;UnlitShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;457;-1895.331,-1525.137;Inherit;False;2552.716;573.7571;Comment;16;456;460;447;445;442;437;440;452;443;497;302;381;379;380;378;878;Color Correction;1,1,1,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;381;-1877.331,-1484.36;Inherit;False;377;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;379;-1872.331,-1394.36;Inherit;False;376;LiteShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;378;-1880.431,-1229.96;Inherit;False;303;AdvancedShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;380;-1873.331,-1320.359;Inherit;False;373;UnlitShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;438;-3000.311,-958.5049;Inherit;False;InstancedProperty;_Contrast;Contrast;58;0;Create;True;0;0;0;False;2;Header(Color Correction);Space;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;287;-3003.097,-299.7239;Inherit;False;InstancedProperty;_HueShift;Hue Shift;62;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;462;-3003.604,-1048.761;Inherit;False;Global;Global_Contrast;Global_Contrast;16;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;466;-3000.656,-845.6559;Inherit;False;Global;Global_Brightness;Global_Brightness;17;0;Create;True;0;0;0;False;0;False;1;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;463;-2621.604,-1006.761;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;497;-1223.811,-1349.383;Inherit;False;Shading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;467;-2997.656,-671.6559;Inherit;False;Global;Global_Saturation;Global_Saturation;18;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;288;-2685.406,-302.1599;Inherit;False;HueShift;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;464;-2614.604,-818.7599;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;443;-993.5167,-1216.705;Inherit;False;288;HueShift;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;306;-2364.944,-823.1309;Inherit;False;Brightness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;449;-3002.768,-415.6998;Inherit;False;InstancedProperty;_Gamma;Gamma;61;0;Create;True;0;0;0;False;0;False;1;1;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;439;-2367.51,-989.3048;Inherit;False;Contrast;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;465;-2608.604,-655.7609;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GammaToLinearNode;452;-965.6266,-1334.706;Inherit;False;0;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;469;-3001.656,-500.6559;Inherit;False;Global;Global_Gamma;Global_Gamma;19;0;Create;True;0;0;0;False;0;False;0;1;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;442;-720.627,-1302.227;Inherit;False;HueShift;-1;;535;7bf085d763c41b347b965962bb17edb3;0;2;1;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;468;-2599.656,-462.6549;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;307;-2366.944,-665.1309;Inherit;False;Saturation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;440;-578.9672,-1218.848;Inherit;False;439;Contrast;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;878;-315.3089,-1298.239;Inherit;False;ContrastAndBrightness;-1;;536;724e85c55bc653742b4bde12565a05c1;0;3;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;6;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;459;-2376.982,-470.1268;Inherit;False;Gamma;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;445;-222.3336,-1165.137;Inherit;False;307;Saturation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;460;65.63246,-1164.463;Inherit;False;459;Gamma;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;447;24.29643,-1278.239;Inherit;False;SaturateColor;-1;;537;e43b9161afcb39847ad151c18bc15089;0;2;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;456;344.7003,-1277.092;Inherit;False;GammaCorrection;-1;;538;2496b24f9fa761046bab208002f25f7b;0;2;7;COLOR;0,0,0,0;False;5;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;1005;-1585.801,-2496.793;Inherit;False;Property;_Keyword1;Keyword 1;3;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;403;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;85;-1351.161,-2496.129;Inherit;False;ShadowColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;207;-1864.789,-2276.088;Inherit;False;InstancedProperty;_SpecularColor;Specular Color;31;0;Create;True;0;0;0;False;3;Header(Specular);Space;ShowIf(Advanced, Basic);False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;219;-2968.287,-2957.159;Inherit;False;InstancedProperty;_SpecularDistance;Specular Distance;32;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;730;-2993.753,-1159.532;Inherit;False;InstancedProperty;_RimOperationAdd_Blend;Rim Operation Add_Blend;38;1;[Enum];Create;True;0;2;Additive;0;Blend;1;0;False;1;ShowIf(Advanced, Basic);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;659;-2993.569,-1336.37;Inherit;False;InstancedProperty;_RimIntensity;Rim Intensity;44;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0;0.1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;732;-2990.753,-1511.532;Inherit;False;InstancedProperty;_RimShadowPower;Rim Shadow Power;43;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;1;1;0.001;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;731;-2983.753,-1685.533;Inherit;False;InstancedProperty;_RimShadowOffset;Rim Shadow Offset;42;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0;1;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;658;-2990.569,-1846.37;Inherit;False;InstancedProperty;_RimSmoothness;Rim Smoothness;41;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;722;-2997.298,-2014.444;Inherit;False;InstancedProperty;_RimPower;Rim Power;40;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;5;5;0.01;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;271;-2991.965,-2181.752;Inherit;False;InstancedProperty;_RimThreshold;Rim Threshold;39;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;1;-0.1;-1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;70;-2985.96,-2361.789;Inherit;False;InstancedProperty;_SpecularIntensity;Specular Intensity;35;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0.3;0.2;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;624;-2988.501,-2555.169;Inherit;False;InstancedProperty;_SpecularSmoothness;Specular Smoothness;34;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic);False;0;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;68;-2975.744,-2750.702;Inherit;False;InstancedProperty;_SpecularPower;Specular Power;33;0;Create;True;0;0;0;False;2;PowerSlider(8.0);ShowIf(Advanced, Basic);False;8;8;1;256;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;775;2132.883,548.9938;Inherit;False;InstancedProperty;_HighlightPower;Highlight Power;50;0;Create;True;0;0;0;False;1;ShowIf(Advanced);False;5;5;0;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;774;2115.883,448.9944;Inherit;False;InstancedProperty;_HighlightScale;Highlight Scale;49;0;Create;True;0;0;0;False;1;ShowIf(Advanced);False;2;2;0;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.FresnelNode;773;2510.685,431.1864;Inherit;False;Standard;WorldNormal;ViewDir;True;True;5;0;FLOAT3;0,0,1;False;4;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;2;False;3;FLOAT;5;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;357;44.20763,701.7192;Inherit;False;312;SpecularDistance;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;356;62.53257,623.2969;Inherit;False;208;SpecularColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;763;32.68858,1430.67;Inherit;False;755;RimShadowPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;355;20.20762,550.7194;Inherit;False;313;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;351;65.63963,230.427;Inherit;False;85;ShadowColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;764;57.68858,1513.67;Inherit;False;756;RimIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;837;1268.048,399.9294;Inherit;False;836;GradientColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;350;88.74559,142.1561;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;653;78.26561,1014.403;Inherit;False;269;RimColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;760;71.68858,1185.67;Inherit;False;752;RimPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;352;57.20762,316.7192;Inherit;False;316;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;652;69.72862,1099.651;Inherit;False;309;RimScale;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;765;55.68858,1595.67;Inherit;False;757;RimOperation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;762;29.68858,1349.67;Inherit;False;754;RimShadowOffset;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;761;39.68858,1266.67;Inherit;False;753;RimSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;358;61.20762,776.7192;Inherit;False;311;SpecularPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;818;2768.897,435.0751;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;758;28.68858,860.6696;Inherit;False;735;SpecularSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;827;1308.356,314.4067;Inherit;False;826;Rainbow;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;354;48.20762,468.7193;Inherit;False;314;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;353;66.20763,394.7195;Inherit;False;315;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;768;1253.077,131.5701;Inherit;False;InstancedProperty;_HighlightColor;Highlight Color;46;0;Create;True;0;0;0;False;2;ShowIf(Advanced);ShowOnlyIf(Single);False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.GetLocalVarNode;359;37.20763,935.7198;Inherit;False;310;SpecularIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;801;1588.31,217.8717;Inherit;False;Property;_HighlightType;Highlight Type;45;0;Create;True;0;0;0;False;3;ShowIf(Advanced);Header(Highlight);Space;False;0;0;0;True;;KeywordEnum;3;SingleColor;Rainbow;CustomGradient;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;771;2913.908,438.1994;Inherit;False;Highlight;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;811;1252.926,1191.747;Inherit;False;771;Highlight;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;803;1920.936,222.4339;Inherit;False;HighlightColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;805;1247.942,1029.458;Inherit;False;377;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;807;1219.942,808.4576;Inherit;False;803;HighlightColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;772;1234.326,708.6611;Inherit;False;771;Highlight;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;814;1241.926,1363.747;Inherit;False;803;HighlightColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.OneMinusNode;810;1449.926,1183.747;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;769;1235.302,907.584;Inherit;False;InstancedProperty;_HighlightValue;Highlight Value;57;0;Create;True;0;0;0;False;1;ShowIf(Advanced);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;806;1469.942,725.4576;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;767;1226.39,585.0436;Inherit;False;377;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;813;1492.926,1281.747;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.BreakToComponentsNode;847;1565.667,883.8369;Inherit;False;COLOR;1;0;COLOR;0,0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;808;1614.959,1109.444;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.WireNode;848;1598.408,812.8668;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;812;1846.926,1150.747;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;845;1748.667,896.8369;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;777;1625.348,671.6816;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;816;2011.775,1037.857;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;770;1960.905,595.8351;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;815;1804.632,1406.91;Inherit;False;InstancedProperty;_HighlightOperation;Highlight Operation;48;1;[Enum];Create;True;0;2;Additive;0;Blend;1;0;False;1;ShowIf(Advanced);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;804;2375.942,774.4576;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SaturateNode;853;2575.139,772.4559;Inherit;False;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;303;2778.902,773.1805;Inherit;False;AdvancedShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1011;480.7846,588.1072;Inherit;False;CustomLighting;-1;;549;6ebff8702ed09a04ca8e87b513c2bed4;0;19;36;COLOR;1,1,1,0;False;44;COLOR;0,0,0,0;False;53;FLOAT;0;False;84;FLOAT;1;False;93;FLOAT;1;False;122;FLOAT;0;False;136;COLOR;1,1,1,0;False;138;FLOAT;0;False;137;FLOAT;8;False;140;FLOAT;0;False;141;FLOAT;0.2;False;146;COLOR;1,1,1,0;False;147;FLOAT;1;False;148;FLOAT;5;False;149;FLOAT;0;False;155;FLOAT;0;False;156;FLOAT;1;False;150;FLOAT;0.2;False;161;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1012;-2527.985,300.5936;Inherit;False;Diffuse;-1;;553;73ca03b702fa91b46929c8e4029eac0f;0;6;3;COLOR;1,1,1,0;False;4;COLOR;0,0,0,0;False;17;FLOAT;0;False;18;FLOAT;1;False;10;FLOAT;1;False;15;FLOAT;1;False;2;COLOR;0;FLOAT;25
Node;AmplifyShaderEditor.RegisterLocalVarNode;269;-1287.655,-1988.164;Inherit;False;RimColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;302;-1586.531,-1406.559;Inherit;False;Property;_Shading;Shading;2;0;Create;True;0;0;0;False;2;Header(Main);Space;False;0;0;0;True;;KeywordEnum;4;Basic;Lite;Unlit;Advanced;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;868;-3518.871,-686.9496;Inherit;False;Property;_WorldUV;WorldUV;21;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;FLOAT2;0,0;False;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT2;0,0;False;6;FLOAT2;0,0;False;7;FLOAT2;0,0;False;8;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.StaticSwitch;538;1909.301,-2071.562;Inherit;False;Property;_SwapTexture;SwapTexture;4;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1014;-1867.383,-2058.539;Inherit;False;423;ProcessedTexture;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;861;-4055.037,-372.2761;Inherit;False;InstancedProperty;_PlaneCoordinate;Plane Coordinate;22;1;[Enum];Create;True;0;2;XZ;0;XY;1;0;False;1;ShowOnlyIf(Worlduv_on);False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1006;-1858.806,-2627.617;Inherit;False;Global;Global_Shadow_Color;Global_Shadow_Color;24;0;Create;True;0;0;0;False;0;False;0,0,0,0;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;86;-1851.178,-2460.626;Inherit;False;InstancedProperty;_ShadowColor;Shadow Color;26;0;Create;True;0;0;0;False;4;Header(Shadow);Space;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;0,0,0,0;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;267;-1862.047,-1963.405;Inherit;False;InstancedProperty;_RimColor;Rim Color;37;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic, OverrideRimColor_on);False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;208;-1344.329,-2254.276;Inherit;False;SpecularColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;1013;-1593.599,-1904.7;Inherit;False;Property;_OverrideRimColor;OverrideRimColor;36;0;Create;True;0;0;0;False;2;Header(Rim);Space;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;437;-588.6252,-1127.826;Inherit;False;306;Brightness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;299;-2999.988,-761.6719;Inherit;False;InstancedProperty;_Brightness;Brightness;59;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;196;-2999.277,-592.5679;Inherit;False;InstancedProperty;_Saturation;Saturation;60;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;377;920.9769,698.0785;Inherit;False;BasicShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;1004;998.6282,-1521.955;Float;False;True;-1;2;PinpinMaterialEditor;0;0;CustomLighting;Pinpin/CustomLighting/Lightup;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;866;-4497.871,-546.9496;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.BreakToComponentsNode;860;-4238.037,-568.2758;Inherit;False;FLOAT3;1;0;FLOAT3;0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.DynamicAppendNode;864;-4043.038,-484.2758;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;863;-4040.038,-580.2758;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;867;-4826.871,-415.9496;Inherit;False;InstancedProperty;_WorldTiling;World Tiling;23;0;Create;True;0;0;0;False;1;ShowOnlyIf(Worlduv_on);False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.WorldPosInputsNode;858;-4843.037,-571.2758;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SamplerNode;1020;-235.1662,-686.2574;Inherit;True;Property;_WhiteAlphaGradient;WhiteAlphaGradient;64;0;Create;True;0;0;0;False;0;False;-1;4f764b6d6e113b247bacc8c47ccebde6;4f764b6d6e113b247bacc8c47ccebde6;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;1035;-431.7972,-659.8135;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.BreakToComponentsNode;1033;-625.8961,-658.2134;Inherit;False;FLOAT3;1;0;FLOAT3;0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1032;-1148.523,-652.5739;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.WorldPosInputsNode;1037;-1518.169,-655.1942;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.SimpleAddOpNode;1047;-889.6908,-653.7272;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;1038;-1318.248,-584.4819;Inherit;False;Constant;_Float0;Float 0;66;0;Create;True;0;0;0;False;0;False;0.1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1049;-1045.36,-473.2342;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1048;-1210.36,-406.2342;Inherit;False;Constant;_Float2;Float 0;66;0;Create;True;0;0;0;False;0;False;0.5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;1050;-1190.36,-477.2342;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1016;-146.4392,-496.6575;Inherit;False;Property;_PowerColor;PowerColor;63;0;Create;True;0;0;0;False;0;False;1,0,0.4209614,1;1,0,0.4672885,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.LerpOp;1031;428.2447,-613.0875;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1029;89.14876,-367.011;Inherit;False;Property;_Power;Power;65;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1022;79.93803,-586.3893;Inherit;True;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1051;-1415.91,-474.4273;Inherit;False;UnscaledTime;0;;554;0bd32492b8b6476439a681793d192753;0;1;5;FLOAT;1;False;1;FLOAT;0
WireConnection;532;0;54;0
WireConnection;563;13;533;0
WireConnection;563;8;484;0
WireConnection;564;13;535;0
WireConnection;564;8;539;0
WireConnection;565;13;537;0
WireConnection;565;8;540;0
WireConnection;595;0;563;68
WireConnection;595;1;564;68
WireConnection;596;0;595;0
WireConnection;596;1;565;68
WireConnection;566;13;542;0
WireConnection;566;8;541;0
WireConnection;567;13;548;0
WireConnection;567;8;549;0
WireConnection;597;0;596;0
WireConnection;597;1;566;68
WireConnection;568;13;547;0
WireConnection;568;8;550;0
WireConnection;598;0;597;0
WireConnection;598;1;567;68
WireConnection;569;13;553;0
WireConnection;569;8;551;0
WireConnection;599;0;598;0
WireConnection;599;1;568;68
WireConnection;570;13;554;0
WireConnection;570;8;552;0
WireConnection;600;0;599;0
WireConnection;600;1;569;68
WireConnection;781;0;779;1
WireConnection;781;1;779;2
WireConnection;601;0;600;0
WireConnection;601;1;570;68
WireConnection;790;0;781;0
WireConnection;790;1;791;0
WireConnection;783;0;782;0
WireConnection;587;13;572;0
WireConnection;587;8;573;0
WireConnection;780;0;790;0
WireConnection;780;2;783;0
WireConnection;602;0;601;0
WireConnection;602;1;587;68
WireConnection;588;13;571;0
WireConnection;588;8;574;0
WireConnection;603;0;602;0
WireConnection;603;1;588;68
WireConnection;589;13;577;0
WireConnection;589;8;575;0
WireConnection;785;0;780;0
WireConnection;786;0;802;0
WireConnection;590;13;578;0
WireConnection;590;8;576;0
WireConnection;604;0;603;0
WireConnection;604;1;589;68
WireConnection;787;0;785;1
WireConnection;787;1;786;0
WireConnection;605;0;604;0
WireConnection;605;1;590;68
WireConnection;591;13;580;0
WireConnection;591;8;581;0
WireConnection;862;0;863;0
WireConnection;862;1;864;0
WireConnection;862;2;861;0
WireConnection;834;0;787;0
WireConnection;606;0;605;0
WireConnection;606;1;591;68
WireConnection;592;13;579;0
WireConnection;592;8;582;0
WireConnection;778;1;833;0
WireConnection;593;13;585;0
WireConnection;593;8;583;0
WireConnection;607;0;606;0
WireConnection;607;1;592;68
WireConnection;854;0;868;0
WireConnection;877;1;778;6
WireConnection;877;2;797;0
WireConnection;594;13;586;0
WireConnection;594;8;584;0
WireConnection;608;0;607;0
WireConnection;608;1;593;68
WireConnection;799;1;877;0
WireConnection;799;2;800;0
WireConnection;609;0;608;0
WireConnection;609;1;594;68
WireConnection;611;0;610;0
WireConnection;611;1;869;0
WireConnection;796;0;799;0
WireConnection;795;7;796;0
WireConnection;795;5;798;0
WireConnection;423;0;538;0
WireConnection;851;0;795;0
WireConnection;844;1;843;0
WireConnection;409;1;408;0
WireConnection;409;0;300;0
WireConnection;850;0;851;0
WireConnection;850;1;851;1
WireConnection;850;2;851;2
WireConnection;407;1;406;0
WireConnection;407;0;214;0
WireConnection;404;1;405;0
WireConnection;404;0;200;0
WireConnection;297;0;424;0
WireConnection;297;1;57;0
WireConnection;403;1;402;0
WireConnection;403;0;172;0
WireConnection;842;1;844;0
WireConnection;313;0;409;0
WireConnection;735;0;624;0
WireConnection;316;0;403;0
WireConnection;754;0;731;0
WireConnection;311;0;68;0
WireConnection;183;0;297;0
WireConnection;757;0;730;0
WireConnection;310;0;70;0
WireConnection;756;0;659;0
WireConnection;752;0;722;0
WireConnection;826;0;850;0
WireConnection;836;0;842;0
WireConnection;755;0;732;0
WireConnection;753;0;658;0
WireConnection;315;0;404;0
WireConnection;309;0;271;0
WireConnection;314;0;407;0
WireConnection;312;0;219;0
WireConnection;376;0;1012;0
WireConnection;373;0;368;0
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
WireConnection;442;1;452;0
WireConnection;442;5;443;0
WireConnection;468;0;469;0
WireConnection;468;1;449;0
WireConnection;307;0;465;0
WireConnection;878;1;442;0
WireConnection;878;2;440;0
WireConnection;878;6;437;0
WireConnection;459;0;468;0
WireConnection;447;1;878;0
WireConnection;447;2;445;0
WireConnection;456;7;447;0
WireConnection;456;5;460;0
WireConnection;1005;1;1006;0
WireConnection;1005;0;86;0
WireConnection;85;0;1005;0
WireConnection;773;2;774;0
WireConnection;773;3;775;0
WireConnection;818;0;773;0
WireConnection;801;1;768;0
WireConnection;801;0;827;0
WireConnection;801;2;837;0
WireConnection;771;0;818;0
WireConnection;803;0;801;0
WireConnection;810;0;811;0
WireConnection;806;0;772;0
WireConnection;806;1;807;0
WireConnection;813;0;811;0
WireConnection;813;1;814;0
WireConnection;847;0;807;0
WireConnection;808;0;805;0
WireConnection;808;1;810;0
WireConnection;848;0;769;0
WireConnection;812;0;808;0
WireConnection;812;1;813;0
WireConnection;845;0;848;0
WireConnection;845;1;847;3
WireConnection;777;0;767;0
WireConnection;777;1;806;0
WireConnection;816;0;805;0
WireConnection;816;1;812;0
WireConnection;816;2;845;0
WireConnection;770;0;767;0
WireConnection;770;1;777;0
WireConnection;770;2;845;0
WireConnection;804;0;770;0
WireConnection;804;1;816;0
WireConnection;804;2;815;0
WireConnection;853;0;804;0
WireConnection;303;0;853;0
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
WireConnection;1011;146;653;0
WireConnection;1011;147;652;0
WireConnection;1011;148;760;0
WireConnection;1011;149;761;0
WireConnection;1011;155;762;0
WireConnection;1011;156;763;0
WireConnection;1011;150;764;0
WireConnection;1011;161;765;0
WireConnection;1012;3;333;0
WireConnection;1012;4;334;0
WireConnection;1012;17;335;0
WireConnection;1012;18;336;0
WireConnection;1012;10;337;0
WireConnection;1012;15;338;0
WireConnection;269;0;1014;0
WireConnection;302;1;381;0
WireConnection;302;0;379;0
WireConnection;302;2;380;0
WireConnection;302;3;378;0
WireConnection;868;1;855;0
WireConnection;868;0;862;0
WireConnection;538;1;611;0
WireConnection;538;0;609;0
WireConnection;208;0;1014;0
WireConnection;1013;1;1014;0
WireConnection;1013;0;267;0
WireConnection;377;0;1011;0
WireConnection;1004;2;1031;0
WireConnection;1004;13;456;0
WireConnection;866;0;858;0
WireConnection;866;1;867;0
WireConnection;860;0;866;0
WireConnection;864;0;860;0
WireConnection;864;1;860;1
WireConnection;863;0;860;0
WireConnection;863;1;860;2
WireConnection;1020;1;1035;0
WireConnection;1035;0;1033;0
WireConnection;1035;1;1033;2
WireConnection;1033;0;1047;0
WireConnection;1032;0;1037;0
WireConnection;1032;1;1038;0
WireConnection;1047;0;1032;0
WireConnection;1047;1;1049;0
WireConnection;1049;0;1050;0
WireConnection;1049;1;1048;0
WireConnection;1050;0;1051;0
WireConnection;1031;1;1022;0
WireConnection;1031;2;1029;0
WireConnection;1022;0;1020;4
WireConnection;1022;1;1016;0
ASEEND*/
//CHKSM=6AEC22581D127B63AD6B3245C4E4694151386E22