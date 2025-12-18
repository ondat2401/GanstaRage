// Upgrade NOTE: upgraded instancing buffer 'PinpinCustomLightingOutline' to new syntax.
// Upgrade NOTE: upgraded instancing buffer 'PinpinCustomLightingOutlineOutline' to new syntax.

// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/CustomLighting/Outline"
{
	Properties
	{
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
		[Header(Color)][Space]_Color("Color", Color) = (1,1,1,1)
		[NoScaleOffset]_MainTex("MainTex", 2D) = "white" {}
		[Header(Shadow)][Space][ShowIf(Advanced, Basic, Lite)]_ShadowColor("Shadow Color", Color) = (0,0,0,0)
		[Header(Outline)][Space]_OutlineColor("Outline Color", Color) = (0,0,0,1)
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampThreshold("Ramp Threshold", Range( -1 , 1)) = 0
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_RampSmooth("Ramp Smooth", Range( 0.01 , 2)) = 1
		[ShowIf(Advanced, Basic, Lite)][ShowOnlyIf(Override)]_CastedShadowIntensity("Casted Shadow Intensity", Range( 0 , 1)) = 1
		_OutlineWidth("Outline Width", Float) = 0.01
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
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ }
		Cull Front
		CGPROGRAM
		#pragma target 3.0
		#pragma surface outlineSurf Outline nofog  keepalpha noshadow noambient novertexlights nolightmap nodynlightmap nodirlightmap nometa noforwardadd vertex:outlineVertexDataFunc 
		
		UNITY_INSTANCING_BUFFER_START(PinpinCustomLightingOutlineOutline)
		UNITY_INSTANCING_BUFFER_END(PinpinCustomLightingOutlineOutline)
		void outlineVertexDataFunc( inout appdata_full v, out Input o )
		{
			UNITY_INITIALIZE_OUTPUT( Input, o );
			float outlineVar = _OutlineWidth;
			v.vertex.xyz += ( v.normal * outlineVar );
		}
		inline half4 LightingOutline( SurfaceOutput s, half3 lightDir, half atten ) { return half4 ( 0,0,0, s.Alpha); }
		void outlineSurf( Input i, inout SurfaceOutput o )
		{
			o.Emission = _OutlineColor.rgb;
		}
		ENDCG
		

		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGINCLUDE
		#include "UnityPBSLighting.cginc"
		#include "UnityCG.cginc"
		#include "UnityShaderVariables.cginc"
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

		uniform half Global_Contrast;
		uniform sampler2D _MainTex;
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
		uniform sampler2D _HighlightGradient;
		uniform half Global_Brightness;
		uniform half Global_Saturation;
		uniform half Global_Gamma;
		uniform half4 _OutlineColor;
		uniform half _OutlineWidth;

		UNITY_INSTANCING_BUFFER_START(PinpinCustomLightingOutline)
			UNITY_DEFINE_INSTANCED_PROP(half4, _RimColor)
#define _RimColor_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half4, _ShadowColor)
#define _ShadowColor_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half4, _Color)
#define _Color_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half4, _HighlightColor)
#define _HighlightColor_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half4, _SpecularColor)
#define _SpecularColor_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RimPower)
#define _RimPower_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RimSmoothness)
#define _RimSmoothness_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RimIntensity)
#define _RimIntensity_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RimOperationAdd_Blend)
#define _RimOperationAdd_Blend_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularDistance)
#define _SpecularDistance_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularPower)
#define _SpecularPower_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularSmoothness)
#define _SpecularSmoothness_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _SpecularIntensity)
#define _SpecularIntensity_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightScale)
#define _HighlightScale_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightPower)
#define _HighlightPower_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightContrast)
#define _HighlightContrast_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightTiling)
#define _HighlightTiling_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightRotation)
#define _HighlightRotation_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightSpeed)
#define _HighlightSpeed_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightSaturation)
#define _HighlightSaturation_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightGamma)
#define _HighlightGamma_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightValue)
#define _HighlightValue_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HighlightOperation)
#define _HighlightOperation_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _Brightness)
#define _Brightness_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RimShadowPower)
#define _RimShadowPower_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RimShadowOffset)
#define _RimShadowOffset_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _Contrast)
#define _Contrast_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _Saturation)
#define _Saturation_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _HueShift)
#define _HueShift_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _PlaneCoordinate)
#define _PlaneCoordinate_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine0)
#define _NewLine0_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine1)
#define _NewLine1_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine2)
#define _NewLine2_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine3)
#define _NewLine3_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine4)
#define _NewLine4_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine5)
#define _NewLine5_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine6)
#define _NewLine6_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine7)
#define _NewLine7_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RimThreshold)
#define _RimThreshold_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine8)
#define _NewLine8_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine10)
#define _NewLine10_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine11)
#define _NewLine11_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine12)
#define _NewLine12_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine13)
#define _NewLine13_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine14)
#define _NewLine14_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine15)
#define _NewLine15_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RampThreshold)
#define _RampThreshold_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _RampSmooth)
#define _RampSmooth_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _CastedShadowIntensity)
#define _CastedShadowIntensity_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _ShadowIntensity)
#define _ShadowIntensity_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _NewLine9)
#define _NewLine9_arr PinpinCustomLightingOutline
			UNITY_DEFINE_INSTANCED_PROP(half, _Gamma)
#define _Gamma_arr PinpinCustomLightingOutline
		UNITY_INSTANCING_BUFFER_END(PinpinCustomLightingOutline)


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

		void vertexDataFunc( inout appdata_full v, out Input o )
		{
			UNITY_INITIALIZE_OUTPUT( Input, o );
			half3 Outline1008 = 0;
			v.vertex.xyz += Outline1008;
			v.vertex.w = 1;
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
			half _Contrast_Instance = UNITY_ACCESS_INSTANCED_PROP(_Contrast_arr, _Contrast);
			half Contrast1281 = ( Global_Contrast * _Contrast_Instance );
			half _HueShift_Instance = UNITY_ACCESS_INSTANCED_PROP(_HueShift_arr, _HueShift);
			half HueShift1278 = _HueShift_Instance;
			half3 break1065 = ( float3( 0,0,0 ).x * 0.0 );
			half2 appendResult1076 = (half2(break1065.x , break1065.z));
			half2 appendResult1078 = (half2(break1065.x , break1065.y));
			half _PlaneCoordinate_Instance = UNITY_ACCESS_INSTANCED_PROP(_PlaneCoordinate_arr, _PlaneCoordinate);
			half2 lerpResult1084 = lerp( appendResult1076 , appendResult1078 , _PlaneCoordinate_Instance);
			#ifdef _WORLDUV_ON
				half2 staticSwitch1088 = lerpResult1084;
			#else
				half2 staticSwitch1088 = i.uv_texcoord;
			#endif
			half2 UV1095 = staticSwitch1088;
			half2 uv16_g539 = i.uv_texcoord;
			half2 break24_g539 = uv16_g539;
			half inputline26_g539 = floor( 0.0 );
			half _NewLine0_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine0_arr, _NewLine0);
			half copiedline29_g539 = floor( _NewLine0_Instance );
			half count33_g539 = 16.0;
			half2 appendResult57_g539 = (half2(break24_g539.x , ( break24_g539.y + ( -( inputline26_g539 - copiedline29_g539 ) / count33_g539 ) )));
			half4 copiedcolor43_g539 = tex2D( _MainTex, appendResult57_g539 );
			half temp_output_18_0_g540 = ( 1.0 / count33_g539 );
			half temp_output_9_0_g539 = step( abs( ( ( ( 2.0 * uv16_g539.y ) + -temp_output_18_0_g540 ) - ( floor( inputline26_g539 ) * ( temp_output_18_0_g540 * 2.0 ) ) ) ) , temp_output_18_0_g540 );
			half4 temp_output_45_0_g539 = ( copiedcolor43_g539 * temp_output_9_0_g539 );
			half2 uv16_g541 = i.uv_texcoord;
			half2 break24_g541 = uv16_g541;
			half inputline26_g541 = floor( 1.0 );
			half _NewLine1_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine1_arr, _NewLine1);
			half copiedline29_g541 = floor( _NewLine1_Instance );
			half count33_g541 = 16.0;
			half2 appendResult57_g541 = (half2(break24_g541.x , ( break24_g541.y + ( -( inputline26_g541 - copiedline29_g541 ) / count33_g541 ) )));
			half4 copiedcolor43_g541 = tex2D( _MainTex, appendResult57_g541 );
			half temp_output_18_0_g542 = ( 1.0 / count33_g541 );
			half temp_output_9_0_g541 = step( abs( ( ( ( 2.0 * uv16_g541.y ) + -temp_output_18_0_g542 ) - ( floor( inputline26_g541 ) * ( temp_output_18_0_g542 * 2.0 ) ) ) ) , temp_output_18_0_g542 );
			half4 temp_output_45_0_g541 = ( copiedcolor43_g541 * temp_output_9_0_g541 );
			half2 uv16_g543 = i.uv_texcoord;
			half2 break24_g543 = uv16_g543;
			half inputline26_g543 = floor( 2.0 );
			half _NewLine2_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine2_arr, _NewLine2);
			half copiedline29_g543 = floor( _NewLine2_Instance );
			half count33_g543 = 16.0;
			half2 appendResult57_g543 = (half2(break24_g543.x , ( break24_g543.y + ( -( inputline26_g543 - copiedline29_g543 ) / count33_g543 ) )));
			half4 copiedcolor43_g543 = tex2D( _MainTex, appendResult57_g543 );
			half temp_output_18_0_g544 = ( 1.0 / count33_g543 );
			half temp_output_9_0_g543 = step( abs( ( ( ( 2.0 * uv16_g543.y ) + -temp_output_18_0_g544 ) - ( floor( inputline26_g543 ) * ( temp_output_18_0_g544 * 2.0 ) ) ) ) , temp_output_18_0_g544 );
			half4 temp_output_45_0_g543 = ( copiedcolor43_g543 * temp_output_9_0_g543 );
			half2 uv16_g545 = i.uv_texcoord;
			half2 break24_g545 = uv16_g545;
			half inputline26_g545 = floor( 3.0 );
			half _NewLine3_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine3_arr, _NewLine3);
			half copiedline29_g545 = floor( _NewLine3_Instance );
			half count33_g545 = 16.0;
			half2 appendResult57_g545 = (half2(break24_g545.x , ( break24_g545.y + ( -( inputline26_g545 - copiedline29_g545 ) / count33_g545 ) )));
			half4 copiedcolor43_g545 = tex2D( _MainTex, appendResult57_g545 );
			half temp_output_18_0_g546 = ( 1.0 / count33_g545 );
			half temp_output_9_0_g545 = step( abs( ( ( ( 2.0 * uv16_g545.y ) + -temp_output_18_0_g546 ) - ( floor( inputline26_g545 ) * ( temp_output_18_0_g546 * 2.0 ) ) ) ) , temp_output_18_0_g546 );
			half4 temp_output_45_0_g545 = ( copiedcolor43_g545 * temp_output_9_0_g545 );
			half2 uv16_g547 = i.uv_texcoord;
			half2 break24_g547 = uv16_g547;
			half inputline26_g547 = floor( 4.0 );
			half _NewLine4_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine4_arr, _NewLine4);
			half copiedline29_g547 = floor( _NewLine4_Instance );
			half count33_g547 = 16.0;
			half2 appendResult57_g547 = (half2(break24_g547.x , ( break24_g547.y + ( -( inputline26_g547 - copiedline29_g547 ) / count33_g547 ) )));
			half4 copiedcolor43_g547 = tex2D( _MainTex, appendResult57_g547 );
			half temp_output_18_0_g548 = ( 1.0 / count33_g547 );
			half temp_output_9_0_g547 = step( abs( ( ( ( 2.0 * uv16_g547.y ) + -temp_output_18_0_g548 ) - ( floor( inputline26_g547 ) * ( temp_output_18_0_g548 * 2.0 ) ) ) ) , temp_output_18_0_g548 );
			half4 temp_output_45_0_g547 = ( copiedcolor43_g547 * temp_output_9_0_g547 );
			half2 uv16_g549 = i.uv_texcoord;
			half2 break24_g549 = uv16_g549;
			half inputline26_g549 = floor( 5.0 );
			half _NewLine5_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine5_arr, _NewLine5);
			half copiedline29_g549 = floor( _NewLine5_Instance );
			half count33_g549 = 16.0;
			half2 appendResult57_g549 = (half2(break24_g549.x , ( break24_g549.y + ( -( inputline26_g549 - copiedline29_g549 ) / count33_g549 ) )));
			half4 copiedcolor43_g549 = tex2D( _MainTex, appendResult57_g549 );
			half temp_output_18_0_g550 = ( 1.0 / count33_g549 );
			half temp_output_9_0_g549 = step( abs( ( ( ( 2.0 * uv16_g549.y ) + -temp_output_18_0_g550 ) - ( floor( inputline26_g549 ) * ( temp_output_18_0_g550 * 2.0 ) ) ) ) , temp_output_18_0_g550 );
			half4 temp_output_45_0_g549 = ( copiedcolor43_g549 * temp_output_9_0_g549 );
			half2 uv16_g551 = i.uv_texcoord;
			half2 break24_g551 = uv16_g551;
			half inputline26_g551 = floor( 6.0 );
			half _NewLine6_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine6_arr, _NewLine6);
			half copiedline29_g551 = floor( _NewLine6_Instance );
			half count33_g551 = 16.0;
			half2 appendResult57_g551 = (half2(break24_g551.x , ( break24_g551.y + ( -( inputline26_g551 - copiedline29_g551 ) / count33_g551 ) )));
			half4 copiedcolor43_g551 = tex2D( _MainTex, appendResult57_g551 );
			half temp_output_18_0_g552 = ( 1.0 / count33_g551 );
			half temp_output_9_0_g551 = step( abs( ( ( ( 2.0 * uv16_g551.y ) + -temp_output_18_0_g552 ) - ( floor( inputline26_g551 ) * ( temp_output_18_0_g552 * 2.0 ) ) ) ) , temp_output_18_0_g552 );
			half4 temp_output_45_0_g551 = ( copiedcolor43_g551 * temp_output_9_0_g551 );
			half2 uv16_g553 = i.uv_texcoord;
			half2 break24_g553 = uv16_g553;
			half inputline26_g553 = floor( 7.0 );
			half _NewLine7_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine7_arr, _NewLine7);
			half copiedline29_g553 = floor( _NewLine7_Instance );
			half count33_g553 = 16.0;
			half2 appendResult57_g553 = (half2(break24_g553.x , ( break24_g553.y + ( -( inputline26_g553 - copiedline29_g553 ) / count33_g553 ) )));
			half4 copiedcolor43_g553 = tex2D( _MainTex, appendResult57_g553 );
			half temp_output_18_0_g554 = ( 1.0 / count33_g553 );
			half temp_output_9_0_g553 = step( abs( ( ( ( 2.0 * uv16_g553.y ) + -temp_output_18_0_g554 ) - ( floor( inputline26_g553 ) * ( temp_output_18_0_g554 * 2.0 ) ) ) ) , temp_output_18_0_g554 );
			half4 temp_output_45_0_g553 = ( copiedcolor43_g553 * temp_output_9_0_g553 );
			half2 uv16_g555 = i.uv_texcoord;
			half2 break24_g555 = uv16_g555;
			half inputline26_g555 = floor( 8.0 );
			half _NewLine8_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine8_arr, _NewLine8);
			half copiedline29_g555 = floor( _NewLine8_Instance );
			half count33_g555 = 16.0;
			half2 appendResult57_g555 = (half2(break24_g555.x , ( break24_g555.y + ( -( inputline26_g555 - copiedline29_g555 ) / count33_g555 ) )));
			half4 copiedcolor43_g555 = tex2D( _MainTex, appendResult57_g555 );
			half temp_output_18_0_g556 = ( 1.0 / count33_g555 );
			half temp_output_9_0_g555 = step( abs( ( ( ( 2.0 * uv16_g555.y ) + -temp_output_18_0_g556 ) - ( floor( inputline26_g555 ) * ( temp_output_18_0_g556 * 2.0 ) ) ) ) , temp_output_18_0_g556 );
			half4 temp_output_45_0_g555 = ( copiedcolor43_g555 * temp_output_9_0_g555 );
			half2 uv16_g557 = i.uv_texcoord;
			half2 break24_g557 = uv16_g557;
			half inputline26_g557 = floor( 9.0 );
			half _NewLine9_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine9_arr, _NewLine9);
			half copiedline29_g557 = floor( _NewLine9_Instance );
			half count33_g557 = 16.0;
			half2 appendResult57_g557 = (half2(break24_g557.x , ( break24_g557.y + ( -( inputline26_g557 - copiedline29_g557 ) / count33_g557 ) )));
			half4 copiedcolor43_g557 = tex2D( _MainTex, appendResult57_g557 );
			half temp_output_18_0_g558 = ( 1.0 / count33_g557 );
			half temp_output_9_0_g557 = step( abs( ( ( ( 2.0 * uv16_g557.y ) + -temp_output_18_0_g558 ) - ( floor( inputline26_g557 ) * ( temp_output_18_0_g558 * 2.0 ) ) ) ) , temp_output_18_0_g558 );
			half4 temp_output_45_0_g557 = ( copiedcolor43_g557 * temp_output_9_0_g557 );
			half2 uv16_g559 = i.uv_texcoord;
			half2 break24_g559 = uv16_g559;
			half inputline26_g559 = floor( 10.0 );
			half _NewLine10_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine10_arr, _NewLine10);
			half copiedline29_g559 = floor( _NewLine10_Instance );
			half count33_g559 = 16.0;
			half2 appendResult57_g559 = (half2(break24_g559.x , ( break24_g559.y + ( -( inputline26_g559 - copiedline29_g559 ) / count33_g559 ) )));
			half4 copiedcolor43_g559 = tex2D( _MainTex, appendResult57_g559 );
			half temp_output_18_0_g560 = ( 1.0 / count33_g559 );
			half temp_output_9_0_g559 = step( abs( ( ( ( 2.0 * uv16_g559.y ) + -temp_output_18_0_g560 ) - ( floor( inputline26_g559 ) * ( temp_output_18_0_g560 * 2.0 ) ) ) ) , temp_output_18_0_g560 );
			half4 temp_output_45_0_g559 = ( copiedcolor43_g559 * temp_output_9_0_g559 );
			half2 uv16_g561 = i.uv_texcoord;
			half2 break24_g561 = uv16_g561;
			half inputline26_g561 = floor( 11.0 );
			half _NewLine11_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine11_arr, _NewLine11);
			half copiedline29_g561 = floor( _NewLine11_Instance );
			half count33_g561 = 16.0;
			half2 appendResult57_g561 = (half2(break24_g561.x , ( break24_g561.y + ( -( inputline26_g561 - copiedline29_g561 ) / count33_g561 ) )));
			half4 copiedcolor43_g561 = tex2D( _MainTex, appendResult57_g561 );
			half temp_output_18_0_g562 = ( 1.0 / count33_g561 );
			half temp_output_9_0_g561 = step( abs( ( ( ( 2.0 * uv16_g561.y ) + -temp_output_18_0_g562 ) - ( floor( inputline26_g561 ) * ( temp_output_18_0_g562 * 2.0 ) ) ) ) , temp_output_18_0_g562 );
			half4 temp_output_45_0_g561 = ( copiedcolor43_g561 * temp_output_9_0_g561 );
			half2 uv16_g563 = i.uv_texcoord;
			half2 break24_g563 = uv16_g563;
			half inputline26_g563 = floor( 12.0 );
			half _NewLine12_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine12_arr, _NewLine12);
			half copiedline29_g563 = floor( _NewLine12_Instance );
			half count33_g563 = 16.0;
			half2 appendResult57_g563 = (half2(break24_g563.x , ( break24_g563.y + ( -( inputline26_g563 - copiedline29_g563 ) / count33_g563 ) )));
			half4 copiedcolor43_g563 = tex2D( _MainTex, appendResult57_g563 );
			half temp_output_18_0_g564 = ( 1.0 / count33_g563 );
			half temp_output_9_0_g563 = step( abs( ( ( ( 2.0 * uv16_g563.y ) + -temp_output_18_0_g564 ) - ( floor( inputline26_g563 ) * ( temp_output_18_0_g564 * 2.0 ) ) ) ) , temp_output_18_0_g564 );
			half4 temp_output_45_0_g563 = ( copiedcolor43_g563 * temp_output_9_0_g563 );
			half2 uv16_g565 = i.uv_texcoord;
			half2 break24_g565 = uv16_g565;
			half inputline26_g565 = floor( 13.0 );
			half _NewLine13_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine13_arr, _NewLine13);
			half copiedline29_g565 = floor( _NewLine13_Instance );
			half count33_g565 = 16.0;
			half2 appendResult57_g565 = (half2(break24_g565.x , ( break24_g565.y + ( -( inputline26_g565 - copiedline29_g565 ) / count33_g565 ) )));
			half4 copiedcolor43_g565 = tex2D( _MainTex, appendResult57_g565 );
			half temp_output_18_0_g566 = ( 1.0 / count33_g565 );
			half temp_output_9_0_g565 = step( abs( ( ( ( 2.0 * uv16_g565.y ) + -temp_output_18_0_g566 ) - ( floor( inputline26_g565 ) * ( temp_output_18_0_g566 * 2.0 ) ) ) ) , temp_output_18_0_g566 );
			half4 temp_output_45_0_g565 = ( copiedcolor43_g565 * temp_output_9_0_g565 );
			half2 uv16_g571 = i.uv_texcoord;
			half2 break24_g571 = uv16_g571;
			half inputline26_g571 = floor( 14.0 );
			half _NewLine14_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine14_arr, _NewLine14);
			half copiedline29_g571 = floor( _NewLine14_Instance );
			half count33_g571 = 16.0;
			half2 appendResult57_g571 = (half2(break24_g571.x , ( break24_g571.y + ( -( inputline26_g571 - copiedline29_g571 ) / count33_g571 ) )));
			half4 copiedcolor43_g571 = tex2D( _MainTex, appendResult57_g571 );
			half temp_output_18_0_g572 = ( 1.0 / count33_g571 );
			half temp_output_9_0_g571 = step( abs( ( ( ( 2.0 * uv16_g571.y ) + -temp_output_18_0_g572 ) - ( floor( inputline26_g571 ) * ( temp_output_18_0_g572 * 2.0 ) ) ) ) , temp_output_18_0_g572 );
			half4 temp_output_45_0_g571 = ( copiedcolor43_g571 * temp_output_9_0_g571 );
			half2 uv16_g574 = i.uv_texcoord;
			half2 break24_g574 = uv16_g574;
			half inputline26_g574 = floor( 15.0 );
			half _NewLine15_Instance = UNITY_ACCESS_INSTANCED_PROP(_NewLine15_arr, _NewLine15);
			half copiedline29_g574 = floor( _NewLine15_Instance );
			half count33_g574 = 16.0;
			half2 appendResult57_g574 = (half2(break24_g574.x , ( break24_g574.y + ( -( inputline26_g574 - copiedline29_g574 ) / count33_g574 ) )));
			half4 copiedcolor43_g574 = tex2D( _MainTex, appendResult57_g574 );
			half temp_output_18_0_g575 = ( 1.0 / count33_g574 );
			half temp_output_9_0_g574 = step( abs( ( ( ( 2.0 * uv16_g574.y ) + -temp_output_18_0_g575 ) - ( floor( inputline26_g574 ) * ( temp_output_18_0_g575 * 2.0 ) ) ) ) , temp_output_18_0_g575 );
			half4 temp_output_45_0_g574 = ( copiedcolor43_g574 * temp_output_9_0_g574 );
			#ifdef _SWAPTEXTURE_ON
				half4 staticSwitch1110 = ( ( ( ( ( ( ( ( ( ( ( ( ( ( ( temp_output_45_0_g539 + temp_output_45_0_g541 ) + temp_output_45_0_g543 ) + temp_output_45_0_g545 ) + temp_output_45_0_g547 ) + temp_output_45_0_g549 ) + temp_output_45_0_g551 ) + temp_output_45_0_g553 ) + temp_output_45_0_g555 ) + temp_output_45_0_g557 ) + temp_output_45_0_g559 ) + temp_output_45_0_g561 ) + temp_output_45_0_g563 ) + temp_output_45_0_g565 ) + temp_output_45_0_g571 ) + temp_output_45_0_g574 );
			#else
				half4 staticSwitch1110 = tex2D( _MainTex, UV1095 );
			#endif
			half4 ProcessedTexture1115 = staticSwitch1110;
			half4 _Color_Instance = UNITY_ACCESS_INSTANCED_PROP(_Color_arr, _Color);
			half4 Color1198 = ( ProcessedTexture1115 * _Color_Instance );
			half4 _ShadowColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_ShadowColor_arr, _ShadowColor);
			half4 ShadowColor1193 = _ShadowColor_Instance;
			half _RampThreshold_Instance = UNITY_ACCESS_INSTANCED_PROP(_RampThreshold_arr, _RampThreshold);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1173 = Global_RampThreshold;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1173 = _RampThreshold_Instance;
			#else
				half staticSwitch1173 = Global_RampThreshold;
			#endif
			half RampThreshold1194 = staticSwitch1173;
			float3 ase_worldPos = i.worldPos;
			#if defined(LIGHTMAP_ON) && UNITY_VERSION < 560 //aseld
			half3 ase_worldlightDir = 0;
			#else //aseld
			half3 ase_worldlightDir = Unity_SafeNormalize( UnityWorldSpaceLightDir( ase_worldPos ) );
			#endif //aseld
			half3 ase_worldNormal = i.worldNormal;
			half3 ase_normWorldNormal = normalize( ase_worldNormal );
			half dotResult2_g581 = dot( ase_worldlightDir , ase_normWorldNormal );
			half temp_output_21_0_g581 = ( RampThreshold1194 + dotResult2_g581 );
			half clampResult19_g581 = clamp( temp_output_21_0_g581 , 0.0 , 1.0 );
			half saferPower20_g581 = abs( clampResult19_g581 );
			half _RampSmooth_Instance = UNITY_ACCESS_INSTANCED_PROP(_RampSmooth_arr, _RampSmooth);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1174 = Global_RampSmooth;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1174 = _RampSmooth_Instance;
			#else
				half staticSwitch1174 = Global_RampSmooth;
			#endif
			half RampSmooth1180 = staticSwitch1174;
			half _CastedShadowIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_CastedShadowIntensity_arr, _CastedShadowIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1157 = Global_CastedShadowIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1157 = _CastedShadowIntensity_Instance;
			#else
				half staticSwitch1157 = Global_CastedShadowIntensity;
			#endif
			half ExtraShadowIntensity1186 = staticSwitch1157;
			half temp_output_122_0_g579 = ExtraShadowIntensity1186;
			half lerpResult14_g581 = lerp( 1.0 , ase_lightAtten , temp_output_122_0_g579);
			#if defined(LIGHTMAP_ON) && ( UNITY_VERSION < 560 || ( defined(LIGHTMAP_SHADOW_MIXING) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SCREEN) ) )//aselc
			half4 ase_lightColor = 0;
			#else //aselc
			half4 ase_lightColor = _LightColor0;
			#endif //aselc
			half _ShadowIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_ShadowIntensity_arr, _ShadowIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1172 = Global_ShadowIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1172 = _ShadowIntensity_Instance;
			#else
				half staticSwitch1172 = Global_ShadowIntensity;
			#endif
			half ShadowAmount1192 = staticSwitch1172;
			half temp_output_93_0_g579 = ShadowAmount1192;
			half4 lerpResult9_g581 = lerp( Color1198 , ShadowColor1193 , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g581 , RampSmooth1180 ) ) * ( lerpResult14_g581 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * temp_output_93_0_g579 ));
			half dotResult31_g581 = dot( half3(0,1,0) , ase_normWorldNormal );
			half3 appendResult41_g581 = (half3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			half dotResult49_g581 = dot( half3(0,-1,0) , ase_normWorldNormal );
			half3 appendResult54_g581 = (half3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			half4 Diffuse133_g579 = saturate( ( ( lerpResult9_g581 + half4( ( saturate( ( ( dotResult31_g581 * 0.5 ) + 0.5 ) ) * ( appendResult41_g581 * Global_Sky_Color.a ) ) , 0.0 ) ) + half4( ( saturate( ( ( dotResult49_g581 * 0.5 ) + 0.5 ) ) * ( appendResult54_g581 * Global_Ground_Color.a ) ) , 0.0 ) ) );
			half4 _RimColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimColor_arr, _RimColor);
			half4 RimColor1188 = _RimColor_Instance;
			half4 RimColor177_g579 = RimColor1188;
			half3 ase_worldViewDir = normalize( UnityWorldSpaceViewDir( ase_worldPos ) );
			half _RimThreshold_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimThreshold_arr, _RimThreshold);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1166 = Global_RimThreshold;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1166 = _RimThreshold_Instance;
			#else
				half staticSwitch1166 = Global_RimThreshold;
			#endif
			half RimScale1179 = staticSwitch1166;
			half Shadows134_g579 = temp_output_21_0_g581;
			half _RimShadowOffset_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowOffset_arr, _RimShadowOffset);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1169 = Global_RimShadowOffset;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1169 = _RimShadowOffset_Instance;
			#else
				half staticSwitch1169 = Global_RimShadowOffset;
			#endif
			half RimShadowOffset1189 = staticSwitch1169;
			half saferPower37_g580 = abs( min( 0.0 , ( Shadows134_g579 + -RimShadowOffset1189 ) ) );
			half _RimShadowPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimShadowPower_arr, _RimShadowPower);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1159 = Global_RimShadowPower;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1159 = _RimShadowPower_Instance;
			#else
				half staticSwitch1159 = Global_RimShadowPower;
			#endif
			half RimShadowPower1177 = staticSwitch1159;
			half _RimPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimPower_arr, _RimPower);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1155 = Global_RimPower;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1155 = _RimPower_Instance;
			#else
				half staticSwitch1155 = Global_RimPower;
			#endif
			half RimPower1183 = staticSwitch1155;
			half fresnelNdotV6_g580 = dot( ase_worldNormal, ase_worldViewDir );
			half fresnelNode6_g580 = ( 0.0 + ( RimScale1179 + ( 1.0 - pow( saferPower37_g580 , RimShadowPower1177 ) ) ) * pow( max( 1.0 - fresnelNdotV6_g580 , 0.0001 ), RimPower1183 ) );
			half _RimSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimSmoothness_arr, _RimSmoothness);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1163 = Global_RimSmoothness;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1163 = _RimSmoothness_Instance;
			#else
				half staticSwitch1163 = Global_RimSmoothness;
			#endif
			half RimSmoothness1182 = staticSwitch1163;
			half lerpResult18_g580 = lerp( step( 0.01 , fresnelNode6_g580 ) , abs( fresnelNode6_g580 ) , RimSmoothness1182);
			half ExtraShadowIntensity132_g579 = temp_output_122_0_g579;
			half lerpResult45_g580 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g579);
			half4 Rim157_g579 = ( ( ( lerpResult18_g580 * float4( 1,1,1,1 ) ) * lerpResult45_g580 ) * 1.0 );
			half _RimIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimIntensity_arr, _RimIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1176 = Global_RimIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1176 = _RimIntensity_Instance;
			#else
				half staticSwitch1176 = Global_RimIntensity;
			#endif
			half RimIntensity1199 = staticSwitch1176;
			half RimIntensity178_g579 = RimIntensity1199;
			half4 temp_output_162_0_g579 = ( Diffuse133_g579 + ( ( RimColor177_g579 * Rim157_g579 ) * RimIntensity178_g579 ) );
			half4 lerpResult173_g579 = lerp( Diffuse133_g579 , ( ( Diffuse133_g579 * ( 1.0 - Rim157_g579 ) ) + ( Rim157_g579 * RimColor177_g579 ) ) , RimIntensity178_g579);
			half _RimOperationAdd_Blend_Instance = UNITY_ACCESS_INSTANCED_PROP(_RimOperationAdd_Blend_arr, _RimOperationAdd_Blend);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1162 = Global_RimOperationAdd_Blend;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1162 = _RimOperationAdd_Blend_Instance;
			#else
				half staticSwitch1162 = Global_RimOperationAdd_Blend;
			#endif
			half RimOperation1197 = staticSwitch1162;
			half4 lerpResult167_g579 = lerp( temp_output_162_0_g579 , lerpResult173_g579 , RimOperation1197);
			half3 temp_cast_3 = (0.01).xxx;
			float3 ase_vertex3Pos = mul( unity_WorldToObject, float4( i.worldPos , 1 ) );
			half4 appendResult6_g582 = (half4(ase_vertex3Pos.x , ase_vertex3Pos.y , ase_vertex3Pos.z , 1.0));
			half3 worldSpaceViewDir4_g582 = WorldSpaceViewDir( appendResult6_g582 );
			half3 normalizeResult16_g582 = normalize( worldSpaceViewDir4_g582 );
			half dotResult1_g582 = dot( normalizeResult16_g582 , reflect( -ase_worldlightDir , ase_normWorldNormal ) );
			half _SpecularDistance_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularDistance_arr, _SpecularDistance);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1154 = Global_SpecularDistance;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1154 = _SpecularDistance_Instance;
			#else
				half staticSwitch1154 = Global_SpecularDistance;
			#endif
			half SpecularDistance1187 = staticSwitch1154;
			half _SpecularPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularPower_arr, _SpecularPower);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1168 = Global_SpecularPower;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1168 = _SpecularPower_Instance;
			#else
				half staticSwitch1168 = Global_SpecularPower;
			#endif
			half SpecularPower1184 = staticSwitch1168;
			half3 temp_output_27_0_g582 = ( ase_lightColor.rgb * ase_lightColor.a * pow( saturate( ( max( dotResult1_g582 , 0.0 ) + SpecularDistance1187 ) ) , SpecularPower1184 ) );
			half _SpecularSmoothness_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularSmoothness_arr, _SpecularSmoothness);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1160 = Global_SpecularSmoothness;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1160 = _SpecularSmoothness_Instance;
			#else
				half staticSwitch1160 = Global_SpecularSmoothness;
			#endif
			half SpecularSmoothness1185 = staticSwitch1160;
			half3 lerpResult30_g582 = lerp( step( temp_cast_3 , temp_output_27_0_g582 ) , temp_output_27_0_g582 , SpecularSmoothness1185);
			half _SpecularIntensity_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularIntensity_arr, _SpecularIntensity);
			#if defined(_GLOBALSETTINGS_DEFAULT)
				half staticSwitch1171 = Global_SpecularIntensity;
			#elif defined(_GLOBALSETTINGS_OVERRIDE)
				half staticSwitch1171 = _SpecularIntensity_Instance;
			#else
				half staticSwitch1171 = Global_SpecularIntensity;
			#endif
			half SpecularIntensity1196 = staticSwitch1171;
			half lerpResult35_g582 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity132_g579);
			half ShadowIntensity131_g579 = temp_output_93_0_g579;
			half4 _SpecularColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_SpecularColor_arr, _SpecularColor);
			half4 SpecularColor1178 = _SpecularColor_Instance;
			half4 Specular144_g579 = saturate( ( half4( ( ( lerpResult30_g582 * SpecularIntensity1196 ) * ( lerpResult35_g582 * ( 1.0 - ShadowIntensity131_g579 ) ) ) , 0.0 ) * SpecularColor1178 ) );
			half4 BasicShading1226 = saturate( ( lerpResult167_g579 + Specular144_g579 ) );
			half dotResult2_g583 = dot( ase_worldlightDir , ase_normWorldNormal );
			half temp_output_21_0_g583 = ( RampThreshold1194 + dotResult2_g583 );
			half clampResult19_g583 = clamp( temp_output_21_0_g583 , 0.0 , 1.0 );
			half saferPower20_g583 = abs( clampResult19_g583 );
			half lerpResult14_g583 = lerp( 1.0 , ase_lightAtten , ExtraShadowIntensity1186);
			half4 lerpResult9_g583 = lerp( Color1198 , ShadowColor1193 , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g583 , RampSmooth1180 ) ) * ( lerpResult14_g583 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * ShadowAmount1192 ));
			half dotResult31_g583 = dot( half3(0,1,0) , ase_normWorldNormal );
			half3 appendResult41_g583 = (half3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			half dotResult49_g583 = dot( half3(0,-1,0) , ase_normWorldNormal );
			half3 appendResult54_g583 = (half3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			half4 LiteShading1259 = saturate( ( ( lerpResult9_g583 + half4( ( saturate( ( ( dotResult31_g583 * 0.5 ) + 0.5 ) ) * ( appendResult41_g583 * Global_Sky_Color.a ) ) , 0.0 ) ) + half4( ( saturate( ( ( dotResult49_g583 * 0.5 ) + 0.5 ) ) * ( appendResult54_g583 * Global_Ground_Color.a ) ) , 0.0 ) ) );
			half4 UnlitShading1262 = Color1198;
			half _HighlightScale_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightScale_arr, _HighlightScale);
			half _HighlightPower_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightPower_arr, _HighlightPower);
			half fresnelNdotV1191 = dot( ase_worldNormal, ase_worldViewDir );
			half fresnelNode1191 = ( 0.0 + _HighlightScale_Instance * pow( max( 1.0 - fresnelNdotV1191 , 0.0001 ), _HighlightPower_Instance ) );
			half Highlight1223 = saturate( fresnelNode1191 );
			half4 _HighlightColor_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightColor_arr, _HighlightColor);
			half _HighlightContrast_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightContrast_arr, _HighlightContrast);
			half2 appendResult1049 = (half2(ase_vertex3Pos.x , ase_vertex3Pos.y));
			half _HighlightTiling_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightTiling_arr, _HighlightTiling);
			half _HighlightRotation_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightRotation_arr, _HighlightRotation);
			float cos1061 = cos( radians( _HighlightRotation_Instance ) );
			float sin1061 = sin( radians( _HighlightRotation_Instance ) );
			half2 rotator1061 = mul( ( appendResult1049 * _HighlightTiling_Instance ) - float2( 0,0 ) , float2x2( cos1061 , -sin1061 , sin1061 , cos1061 )) + float2( 0,0 );
			half _HighlightSpeed_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightSpeed_arr, _HighlightSpeed);
			half mulTime1071 = _Time.y * _HighlightSpeed_Instance;
			half GradientTime1082 = ( rotator1061.y + mulTime1071 );
			float3 hsvTorgb3_g570 = HSVToRGB( float3(GradientTime1082,1.0,1.0) );
			half4 temp_output_1_0_g577 = saturate( ( ( ( _HighlightContrast_Instance * ( half4( hsvTorgb3_g570 , 0.0 ) + -0.5 ) ) + 0.5 ) + 0.0 ) );
			half dotResult7_g577 = dot( temp_output_1_0_g577 , half4( half3(0.299,0.587,0.114) , 0.0 ) );
			half4 temp_cast_9 = (dotResult7_g577).xxxx;
			half _HighlightSaturation_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightSaturation_arr, _HighlightSaturation);
			half4 lerpResult9_g577 = lerp( temp_cast_9 , temp_output_1_0_g577 , _HighlightSaturation_Instance);
			half3 gammaToLinear1112 = GammaToLinearSpace( saturate( lerpResult9_g577 ).rgb );
			half4 temp_output_7_0_g578 = half4( gammaToLinear1112 , 0.0 );
			half3 linearToGamma3_g578 = LinearToGammaSpace( temp_output_7_0_g578.rgb );
			half _HighlightGamma_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightGamma_arr, _HighlightGamma);
			half4 lerpResult1_g578 = lerp( temp_output_7_0_g578 , half4( linearToGamma3_g578 , 0.0 ) , _HighlightGamma_Instance);
			half4 break1149 = saturate( lerpResult1_g578 );
			half4 appendResult1167 = (half4(break1149.r , break1149.g , break1149.b , 1.0));
			half4 Rainbow1195 = appendResult1167;
			half2 appendResult1151 = (half2(0.0 , GradientTime1082));
			half4 GradientColor1190 = tex2D( _HighlightGradient, appendResult1151 );
			#if defined(_HIGHLIGHTTYPE_SINGLECOLOR)
				half4 staticSwitch1224 = _HighlightColor_Instance;
			#elif defined(_HIGHLIGHTTYPE_RAINBOW)
				half4 staticSwitch1224 = Rainbow1195;
			#elif defined(_HIGHLIGHTTYPE_CUSTOMGRADIENT)
				half4 staticSwitch1224 = GradientColor1190;
			#else
				half4 staticSwitch1224 = _HighlightColor_Instance;
			#endif
			half4 HighlightColor1227 = staticSwitch1224;
			half _HighlightValue_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightValue_arr, _HighlightValue);
			half temp_output_1242_0 = ( _HighlightValue_Instance * HighlightColor1227.a );
			half4 lerpResult1247 = lerp( BasicShading1226 , ( BasicShading1226 + ( Highlight1223 * HighlightColor1227 ) ) , temp_output_1242_0);
			half4 lerpResult1245 = lerp( BasicShading1226 , ( ( BasicShading1226 * ( 1.0 - Highlight1223 ) ) + ( Highlight1223 * HighlightColor1227 ) ) , temp_output_1242_0);
			half _HighlightOperation_Instance = UNITY_ACCESS_INSTANCED_PROP(_HighlightOperation_arr, _HighlightOperation);
			half4 lerpResult1249 = lerp( lerpResult1247 , lerpResult1245 , _HighlightOperation_Instance);
			half4 AdvancedShading1260 = saturate( lerpResult1249 );
			#if defined(_SHADING_BASIC)
				half4 staticSwitch1272 = BasicShading1226;
			#elif defined(_SHADING_LITE)
				half4 staticSwitch1272 = LiteShading1259;
			#elif defined(_SHADING_UNLIT)
				half4 staticSwitch1272 = UnlitShading1262;
			#elif defined(_SHADING_ADVANCED)
				half4 staticSwitch1272 = AdvancedShading1260;
			#else
				half4 staticSwitch1272 = BasicShading1226;
			#endif
			half4 Shading1276 = staticSwitch1272;
			half3 gammaToLinear1280 = GammaToLinearSpace( Shading1276.rgb );
			half3 hsvTorgb2_g584 = RGBToHSV( half4( gammaToLinear1280 , 0.0 ).rgb );
			half3 hsvTorgb3_g584 = HSVToRGB( half3(( HueShift1278 + hsvTorgb2_g584.x ),hsvTorgb2_g584.y,hsvTorgb2_g584.z) );
			half _Brightness_Instance = UNITY_ACCESS_INSTANCED_PROP(_Brightness_arr, _Brightness);
			half Brightness1282 = ( Global_Brightness + _Brightness_Instance );
			half4 temp_output_1_0_g586 = saturate( ( ( ( Contrast1281 * ( half4( hsvTorgb3_g584 , 0.0 ) + -0.5 ) ) + 0.5 ) + Brightness1282 ) );
			half dotResult7_g586 = dot( temp_output_1_0_g586 , half4( half3(0.299,0.587,0.114) , 0.0 ) );
			half4 temp_cast_22 = (dotResult7_g586).xxxx;
			half _Saturation_Instance = UNITY_ACCESS_INSTANCED_PROP(_Saturation_arr, _Saturation);
			half Saturation1286 = ( Global_Saturation * _Saturation_Instance );
			half4 lerpResult9_g586 = lerp( temp_cast_22 , temp_output_1_0_g586 , Saturation1286);
			half4 temp_output_7_0_g587 = saturate( lerpResult9_g586 );
			half3 linearToGamma3_g587 = LinearToGammaSpace( temp_output_7_0_g587.rgb );
			half _Gamma_Instance = UNITY_ACCESS_INSTANCED_PROP(_Gamma_arr, _Gamma);
			half Gamma1293 = ( Global_Gamma * _Gamma_Instance );
			half4 lerpResult1_g587 = lerp( temp_output_7_0_g587 , half4( linearToGamma3_g587 , 0.0 ) , Gamma1293);
			c.rgb = saturate( lerpResult1_g587 ).rgb;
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
		#pragma surface surf StandardCustomLighting keepalpha fullforwardshadows vertex:vertexDataFunc 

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
				vertexDataFunc( v, customInputData );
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
Node;AmplifyShaderEditor.CommentaryNode;1011;-1826.484,-6409.71;Inherit;False;3507.149;3035.666;Comment;70;1115;1110;1108;1107;1106;1105;1104;1103;1100;1099;1098;1097;1093;1092;1091;1090;1087;1086;1085;1080;1075;1074;1073;1072;1070;1069;1068;1067;1062;1060;1059;1058;1057;1054;1053;1052;1050;1046;1045;1044;1042;1041;1040;1039;1038;1036;1035;1034;1033;1032;1031;1030;1029;1028;1027;1026;1025;1024;1023;1022;1021;1020;1019;1018;1017;1016;1015;1014;1013;1012;Texture Processing;1,1,1,1;0;0
Node;AmplifyShaderEditor.TexturePropertyNode;1012;-1673.276,-6359.71;Inherit;True;Property;_MainTex;MainTex;22;1;[NoScaleOffset];Create;True;0;0;0;False;0;False;None;None;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.RegisterLocalVarNode;1013;-1418.182,-6350.526;Inherit;False;MainTexture;-1;True;1;0;SAMPLER2D;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1017;-1759.623,-5891.697;Inherit;False;InstancedProperty;_NewLine1;New Line 1;4;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;1;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1016;-1667.85,-5968.472;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1015;-1759.678,-6049.615;Inherit;False;InstancedProperty;_NewLine0;New Line 0;3;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;0;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1014;-1671.352,-6130.52;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;1018;-1427.141,-6132.399;Inherit;False;CopyLine;-1;;539;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;0;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;1021;-1762.199,-5725.122;Inherit;False;InstancedProperty;_NewLine2;New Line 2;5;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;2;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1020;-1425.745,-5964.794;Inherit;False;CopyLine;-1;;541;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;1;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.GetLocalVarNode;1019;-1671.85,-5801.472;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1025;-1144.887,-5967.603;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1024;-1426.745,-5801.794;Inherit;False;CopyLine;-1;;543;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;2;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;1022;-1767.199,-5558.12;Inherit;False;InstancedProperty;_NewLine3;New Line 3;6;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;3;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1023;-1680.199,-5643.121;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;1029;-1431.745,-5634.792;Inherit;False;CopyLine;-1;;545;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;3;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;1026;-992.5892,-5800.508;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1027;-1673.876,-5452.047;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1028;-1759.202,-5374.144;Inherit;False;InstancedProperty;_NewLine4;New Line 4;7;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;4;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1033;-1429.664,-5450.928;Inherit;False;CopyLine;-1;;547;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;4;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.GetLocalVarNode;1032;-1670.373,-5287;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1031;-855.589,-5631.919;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1030;-1759.423,-5203.649;Inherit;False;InstancedProperty;_NewLine5;New Line 5;8;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;5;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1037;-4136.429,228.9254;Inherit;False;1617.297;505.4969;;12;1082;1079;1071;1066;1063;1061;1056;1055;1051;1049;1047;1043;Gradient Time;1,1,1,1;0;0
Node;AmplifyShaderEditor.FunctionNode;1038;-1428.269,-5283.322;Inherit;False;CopyLine;-1;;549;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;5;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;1035;-712.0204,-5439.786;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1034;-1674.373,-5119.998;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1036;-1765.723,-5044.647;Inherit;False;InstancedProperty;_NewLine6;New Line 6;9;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;6;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1042;-1429.269,-5120.32;Inherit;False;CopyLine;-1;;551;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;6;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.PosVertexDataNode;1043;-4086.429,278.9254;Inherit;False;0;0;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.GetLocalVarNode;1040;-1682.723,-4961.647;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1039;-1768.623,-4870.646;Inherit;False;InstancedProperty;_NewLine7;New Line 7;10;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;7;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1041;-565.8324,-5278.313;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1051;-3850.429,596.9263;Inherit;False;InstancedProperty;_HighlightRotation;Highlight Rotation;50;0;Create;True;0;0;0;False;2;ShowOnlyIf(Advanced);ShowIf(CustomGradient, Rainbow);False;228.7059;0;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1050;-1765.963,-4681.338;Inherit;False;InstancedProperty;_NewLine8;New Line 8;11;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;8;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1045;-1432.269,-4952.319;Inherit;False;CopyLine;-1;;553;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;7;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;1044;-414.2135,-5105.867;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1046;-1676.637,-4761.242;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.DynamicAppendNode;1049;-3827.429,311.9254;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1047;-3949.445,453.5364;Inherit;False;InstancedProperty;_HighlightTiling;Highlight Tiling;51;0;Create;True;0;0;0;False;2;ShowOnlyIf(Advanced);ShowIf(CustomGradient, Rainbow);False;1;0;0;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1054;-1673.134,-4596.193;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1052;-1766.484,-4517.846;Inherit;False;InstancedProperty;_NewLine9;New Line 9;12;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;9;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1053;-1432.425,-4760.124;Inherit;False;CopyLine;-1;;555;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;8;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;1057;-246.7867,-4956.74;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;1048;-5642.402,-2279.936;Inherit;False;1830.298;573.3252;Comment;9;1095;1088;1084;1083;1078;1077;1076;1065;1064;UV;1,1,1,1;0;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1055;-3591.343,312.0114;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RadiansOpNode;1056;-3580.531,485.4504;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;1061;-3416.531,353.4495;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1060;-1770.06,-4349.846;Inherit;False;InstancedProperty;_NewLine10;New Line 10;13;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;10;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1058;-106.3092,-4772.751;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1062;-1677.134,-4429.194;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1064;-5249.236,-2076.284;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FunctionNode;1059;-1431.03,-4592.519;Inherit;False;CopyLine;-1;;557;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;9;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;1063;-3511.309,618.4224;Inherit;False;InstancedProperty;_HighlightSpeed;Highlight Speed;49;0;Create;True;0;0;0;False;3;ShowOnlyIf(Advanced);ShowIf(CustomGradient, Rainbow);Space;False;0;0;-5;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.BreakToComponentsNode;1065;-4989.402,-2097.61;Inherit;False;FLOAT3;1;0;FLOAT3;0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.BreakToComponentsNode;1066;-3220.531,355.4495;Inherit;False;FLOAT2;1;0;FLOAT2;0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.SimpleTimeNode;1071;-3152.428,534.9254;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1070;-1776.484,-4176.845;Inherit;False;InstancedProperty;_NewLine11;New Line 11;14;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;11;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1068;-1685.484,-4270.845;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.FunctionNode;1067;-1432.03,-4429.519;Inherit;False;CopyLine;-1;;559;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;10;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;1069;34.95058,-4603.854;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1073;168.9572,-4439.837;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1072;-1437.03,-4261.518;Inherit;False;CopyLine;-1;;561;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;11;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;1074;-1770.487,-3997.867;Inherit;False;InstancedProperty;_NewLine12;New Line 12;15;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;12;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1075;-1679.161,-4079.771;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.DynamicAppendNode;1076;-4791.403,-2109.61;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;1078;-4794.403,-2013.61;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1079;-2892.888,406.9264;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1077;-4806.402,-1901.611;Inherit;False;InstancedProperty;_PlaneCoordinate;Plane Coordinate;20;1;[Enum];Create;True;0;2;XZ;0;XY;1;0;False;1;ShowOnlyIf(Worlduv_on);False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1080;316.0697,-4303.028;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1082;-2743.132,410.1375;Inherit;False;GradientTime;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1085;-1434.949,-4078.651;Inherit;False;CopyLine;-1;;563;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;12;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.CommentaryNode;1081;-2499.524,223.4664;Inherit;False;2857.46;568.3384;Comment;12;1195;1167;1149;1116;1113;1112;1109;1102;1101;1096;1094;1089;Rainbow;1,1,1,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;1086;-1675.658,-3914.724;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.TexCoordVertexDataNode;1083;-4570.402,-2229.61;Inherit;False;0;2;0;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.LerpOp;1084;-4531.402,-2109.61;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1087;-1768.008,-3834.375;Inherit;False;InstancedProperty;_NewLine13;New Line 13;16;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;13;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1089;-2427.023,289.0704;Inherit;False;1082;GradientTime;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1093;-1433.554,-3911.046;Inherit;False;CopyLine;-1;;565;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;13;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.SimpleAddOpNode;1091;451.2916,-4115.143;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;1088;-4270.236,-2216.284;Inherit;False;Property;_WorldUV;WorldUV;19;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;FLOAT2;0,0;False;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT2;0,0;False;6;FLOAT2;0,0;False;7;FLOAT2;0,0;False;8;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;1090;-1679.658,-3747.722;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1092;-1769.008,-3667.372;Inherit;False;InstancedProperty;_NewLine14;New Line 14;17;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;14;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1099;-1688.008,-3589.372;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.RangedFloatNode;1097;-1776.008,-3507.37;Inherit;False;InstancedProperty;_NewLine15;New Line 15;18;1;[IntRange];Create;True;0;0;0;False;1;ShowIf(Swaptexture_on);False;15;0;0;15;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1095;-4023.104,-2224.936;Inherit;False;UV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.FunctionNode;1094;-2046.124,307.5164;Inherit;False;Simple HUE;-1;;570;32abb5f0db087604486c2db83a2e817a;0;1;1;FLOAT;0;False;4;FLOAT3;6;FLOAT;7;FLOAT;5;FLOAT;8
Node;AmplifyShaderEditor.FunctionNode;1100;-1434.554,-3748.044;Inherit;False;CopyLine;-1;;571;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;14;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.RangedFloatNode;1096;-2142.437,478.9794;Inherit;False;InstancedProperty;_HighlightContrast;Highlight Contrast;52;0;Create;True;0;0;0;False;3;ShowOnlyIf(Rainbow);ShowIf(Advanced);Space;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1098;568.0087,-3915.868;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1106;610.8756,-4009.098;Inherit;False;1095;UV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1104;667.6458,-3779.225;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1105;-1439.554,-3581.044;Inherit;False;CopyLine;-1;;574;2efda94b92e33564e9d2623445123d30;0;5;13;SAMPLER2D;0;False;2;FLOAT2;0,0;False;7;FLOAT;15;False;8;FLOAT;8;False;31;FLOAT;16;False;2;COLOR;0;COLOR;68
Node;AmplifyShaderEditor.FunctionNode;1102;-1736.538,317.5034;Inherit;False;ContrastAndBrightness;-1;;576;724e85c55bc653742b4bde12565a05c1;0;3;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;6;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1101;-1720.534,481.1494;Inherit;False;InstancedProperty;_HighlightSaturation;Highlight Saturation;53;0;Create;True;0;0;0;False;2;ShowOnlyIf(Rainbow);ShowIf(Advanced);False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1103;619.5417,-4104.188;Inherit;False;1013;MainTexture;1;0;OBJECT;;False;1;SAMPLER2D;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1107;791.4797,-3585.644;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1109;-1305.636,316.6735;Inherit;False;SaturateColor;-1;;577;e43b9161afcb39847ad151c18bc15089;0;2;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.SamplerNode;1108;835.4257,-3884.43;Inherit;True;Property;_TextureSample2;Texture Sample 2;39;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.GammaToLinearNode;1112;-962.5384,325.5034;Inherit;False;0;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.StaticSwitch;1110;1157.937,-3600.896;Inherit;False;Property;_SwapTexture;SwapTexture;2;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1113;-1280.538,473.5034;Inherit;False;InstancedProperty;_HighlightGamma;Highlight Gamma;54;0;Create;True;0;0;0;False;2;ShowOnlyIf(Rainbow);ShowIf(Advanced);False;1;0;-2;4;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1111;-2490.997,826.9984;Inherit;False;1010.77;324.4797;;4;1190;1164;1151;1114;Custom Gradient;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1115;1437.665,-3598.213;Inherit;False;ProcessedTexture;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;1118;-3797.328,-5548.848;Inherit;False;1102.857;3847.522;Comment;78;1293;1288;1286;1285;1284;1282;1281;1279;1278;1277;1275;1274;1273;1271;1270;1269;1268;1267;1199;1197;1196;1194;1192;1189;1187;1186;1185;1184;1183;1182;1180;1179;1177;1176;1174;1173;1172;1171;1169;1168;1166;1163;1162;1160;1159;1157;1155;1154;1153;1152;1150;1148;1147;1146;1144;1142;1141;1140;1138;1137;1136;1135;1134;1133;1132;1131;1130;1129;1128;1127;1126;1125;1124;1123;1122;1121;1120;1119;Properties;1,1,1,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;1114;-2437.47,957.5944;Inherit;False;1082;GradientTime;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1117;-2642.031,-4510.541;Inherit;False;748.2096;1110.262;Comment;10;1198;1193;1188;1178;1170;1165;1161;1158;1145;1139;Colors;1,1,1,1;0;0
Node;AmplifyShaderEditor.FunctionNode;1116;-695.163,335.0004;Inherit;False;GammaCorrection;-1;;578;2496b24f9fa761046bab208002f25f7b;0;2;7;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;1145;-2612.362,-4326.354;Inherit;False;InstancedProperty;_Color;Color;21;0;Create;True;0;0;0;False;2;Header(Color);Space;False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;1135;-3719.652,-4486.493;Inherit;False;InstancedProperty;_SpecularDistance;Specular Distance;31;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1153;-3744.934,-2865.705;Inherit;False;InstancedProperty;_RimIntensity;Rim Intensity;42;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;1151;-2238.47,939.5944;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.BreakToComponentsNode;1149;-394.4471,348.9894;Inherit;False;COLOR;1;0;COLOR;0,0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.RangedFloatNode;1144;-3725.718,-4372.197;Inherit;False;Global;Global_SpecularPower;Global_SpecularPower;10;0;Create;True;0;0;0;False;0;False;8;0;1;256;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1133;-3739.866,-4084.503;Inherit;False;InstancedProperty;_SpecularSmoothness;Specular Smoothness;33;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1141;-3735.118,-3214.867;Inherit;False;InstancedProperty;_RimShadowOffset;Rim Shadow Offset;40;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1136;-3731.982,-5161.306;Inherit;False;InstancedProperty;_RampSmooth;Ramp Smooth;26;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1146;-3740.986,-3291.979;Inherit;False;Global;Global_RimShadowOffset;Global_Rim Shadow Offset;42;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1147;-3722.069,-4817.492;Inherit;False;Global;Global_CastedShadowIntensity;Global_CastedShadowIntensity;6;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic, Lite);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1120;-3732.271,-5481.38;Inherit;False;Global;Global_RampThreshold;Global_RampThreshold;18;0;Create;True;0;0;0;False;0;False;0;-0.021;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1142;-3747.75,-2951.774;Inherit;False;Global;Global_RimIntensity;Global_Rim Intensity;35;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1150;-3742.118,-3040.866;Inherit;False;InstancedProperty;_RimShadowPower;Rim Shadow Power;41;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;1;0;0.001;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1126;-3733.022,-5397.847;Inherit;False;InstancedProperty;_RampThreshold;Ramp Threshold;25;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1137;-3740.736,-4184.556;Inherit;False;Global;Global_SpecularSmoothness;Global_Specular Smoothness;29;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1131;-3743.33,-3711.086;Inherit;False;InstancedProperty;_RimThreshold;Rim Threshold;37;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;1;1;-1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1138;-3758.35,-2776.738;Inherit;False;Global;Global_RimOperationAdd_Blend;Global_Rim Operation Add_Blend;41;1;[IntRange];Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1152;-3748.663,-3543.778;Inherit;False;InstancedProperty;_RimPower;Rim Power;38;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;5;0;0.01;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1121;-3726.469,-4719.716;Inherit;False;InstancedProperty;_CastedShadowIntensity;Casted Shadow Intensity;27;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1143;-1247.664,-1467.518;Inherit;False;1907.702;1606.848;Comment;32;1260;1258;1249;1247;1246;1245;1243;1242;1241;1240;1239;1238;1237;1236;1235;1234;1233;1232;1231;1230;1229;1228;1227;1224;1223;1221;1212;1206;1205;1191;1175;1156;Highlight (Advanced);1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;1134;-3727.109,-4280.036;Inherit;False;InstancedProperty;_SpecularPower;Specular Power;32;0;Create;True;0;0;0;False;3;PowerSlider(8.0);ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;8;4;1;256;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1140;-3736.113,-5268.212;Inherit;False;Global;Global_RampSmooth;Global_RampSmooth;5;0;Create;True;0;0;0;False;0;False;1;1.198;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1129;-3748.986,-3627.979;Inherit;False;Global;Global_RimPower;Global_Rim Power;33;0;Create;True;0;0;0;False;0;False;5;0;0.01;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1139;-2596.265,-4419.879;Inherit;False;1115;ProcessedTexture;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1124;-3745.118,-2688.866;Inherit;False;InstancedProperty;_RimOperationAdd_Blend;Rim Operation Add_Blend;36;1;[Enum];Create;True;0;2;Additive;0;Blend;1;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1132;-3738.325,-3891.124;Inherit;False;InstancedProperty;_SpecularIntensity;Specular Intensity;34;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;0.3;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1128;-3735.593,-4936.209;Inherit;False;InstancedProperty;_ShadowIntensity;Shadow Intensity;29;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic, Lite);ShowOnlyIf(Override);False;1;0.6083065;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1127;-3722.167,-4591.431;Inherit;False;Global;Global_SpecularDistance;Global_SpecularDistance;9;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1122;-3741.934,-3375.705;Inherit;False;InstancedProperty;_RimSmoothness;Rim Smoothness;39;0;Create;True;0;0;0;False;2;ShowIf(Advanced, Basic);ShowOnlyIf(Override);False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1119;-3733.718,-3979.197;Inherit;False;Global;Global_SpecularIntensity;Global_SpecularIntensity;11;0;Create;True;0;0;0;False;0;False;0.3;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1130;-3737.069,-5045.492;Inherit;False;Global;Global_ShadowIntensity;Global_ShadowIntensity;7;0;Create;True;0;0;0;False;0;False;1;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1148;-3741.986,-3128.979;Inherit;False;Global;Global_RimShadowPower;Global_Rim Shadow Power;43;0;Create;True;0;0;0;False;0;False;1;0;0.001;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1125;-3742.133,-3801.258;Inherit;False;Global;Global_RimThreshold;Global_Rim Threshold;32;0;Create;True;0;0;0;False;0;False;1;0;-1;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1123;-3745.986,-3457.979;Inherit;False;Global;Global_RimSmoothness;Global_Rim Smoothness;34;0;Create;True;0;0;0;False;0;False;1;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1162;-3381.114,-2724.344;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1161;-2607.668,-3605.739;Inherit;False;InstancedProperty;_RimColor;Rim Color;35;0;Create;True;0;0;0;False;3;Header(Rim);Space;ShowIf(Advanced, Basic);False;0.5518868,1,0.9771387,1;0.5518868,1,0.9771387,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;1176;-3385.292,-2927.38;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1164;-2068.459,895.5485;Inherit;True;Property;_HighlightGradient;Highlight Gradient;45;1;[NoScaleOffset];Create;True;0;0;0;False;2;ShowIf(Advanced);ShowOnlyIf(CustomGradient);False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;1175;-320.8939,-998.7786;Inherit;False;InstancedProperty;_HighlightPower;Highlight Power;48;0;Create;True;0;0;0;False;1;ShowIf(Advanced);False;5;0;0;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1170;-2616.154,-3806.723;Inherit;False;InstancedProperty;_SpecularColor;Specular Color;30;0;Create;True;0;0;0;False;3;Header(Specular);Space;ShowIf(Advanced, Basic);False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1158;-2278.344,-4396.999;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;1155;-3370.133,-3591.258;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1163;-3377.114,-3437.346;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1171;-3364.132,-3969.774;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1172;-3362.069,-5015.492;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;1167;-208.847,350.7894;Inherit;False;COLOR;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;1157;-3365.365,-4782.492;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1165;-2611.943,-4006.96;Inherit;False;InstancedProperty;_ShadowColor;Shadow Color;23;0;Create;True;0;0;0;False;3;Header(Shadow);Space;ShowIf(Advanced, Basic, Lite);False;0,0,0,0;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;1169;-3378.114,-3276.346;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1166;-3370.133,-3780.258;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1174;-3365.113,-5211.212;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1173;-3350.802,-5461.283;Inherit;False;Property;_GlobalSettings;GlobalSettings;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;2;Default;Override;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1160;-3370.736,-4161.556;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1159;-3386.114,-3102.345;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1156;-337.8942,-1098.778;Inherit;False;InstancedProperty;_HighlightScale;Highlight Scale;47;0;Create;True;0;0;0;False;1;ShowIf(Advanced);False;2;0;0;5;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1154;-3353.566,-4567.23;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1168;-3359.167,-4347.529;Inherit;False;Property;_Keyword0;Keyword 0;1;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Reference;1173;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1186;-3078.396,-4780.33;Inherit;False;ExtraShadowIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1179;-3077.681,-3792.938;Inherit;False;RimScale;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1194;-3057.996,-5459.169;Inherit;False;RampThreshold;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1185;-3073.736,-4160.556;Inherit;False;SpecularSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1178;-2335.98,-3775.751;Inherit;False;SpecularColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1197;-3094.132,-2734.987;Inherit;False;RimOperation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1182;-3075.899,-3422.898;Inherit;False;RimSmoothness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1177;-3094.133,-3102.988;Inherit;False;RimShadowPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1189;-3078.899,-3265.898;Inherit;False;RimShadowOffset;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1181;-2483.57,-1455.616;Inherit;False;1184.746;1609.385;;21;1226;1225;1222;1220;1219;1218;1217;1216;1215;1214;1213;1211;1210;1209;1208;1207;1204;1203;1202;1201;1200;Basic Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.FresnelNode;1191;56.90713,-1116.586;Inherit;False;Standard;WorldNormal;ViewDir;True;True;5;0;FLOAT3;0,0,1;False;4;FLOAT3;0,0,0;False;1;FLOAT;0;False;2;FLOAT;2;False;3;FLOAT;5;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1187;-3068.672,-4548.279;Inherit;False;SpecularDistance;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1188;-2341.02,-3603.498;Inherit;False;RimColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1190;-1705.313,897.9315;Inherit;False;GradientColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1198;-2104.783,-4396.602;Inherit;False;Color;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1184;-3062.504,-4353.088;Inherit;False;SpecularPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1193;-2341.526,-3992.463;Inherit;False;ShadowColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1192;-3064.813,-5013.379;Inherit;False;ShadowAmount;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1195;-52.72276,343.5485;Inherit;False;Rainbow;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1199;-3085.133,-2918.988;Inherit;False;RimIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1183;-3047.899,-3577.898;Inherit;False;RimPower;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1180;-3064.302,-5216.403;Inherit;False;RampSmooth;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1196;-3067.837,-3968.428;Inherit;False;SpecularIntensity;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1215;-2365.032,-1405.616;Inherit;False;1198;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1210;-2388.137,-1317.345;Inherit;False;1193;ShadowColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1221;-1185.729,-1147.843;Inherit;False;1190;GradientColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1209;-2396.57,-1231.053;Inherit;False;1194;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1206;-1200.7,-1416.202;Inherit;False;InstancedProperty;_HighlightColor;Highlight Color;44;0;Create;True;0;0;0;False;2;ShowIf(Advanced);ShowOnlyIf(Single);False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.GetLocalVarNode;1211;-2398.088,47.89742;Inherit;False;1197;RimOperation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1204;-2396.088,-34.10258;Inherit;False;1199;RimIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1203;-2425.088,-687.1028;Inherit;False;1185;SpecularSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1214;-2433.57,-997.053;Inherit;False;1186;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1213;-2375.511,-533.3688;Inherit;False;1188;RimColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1216;-2387.57,-1153.053;Inherit;False;1180;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1217;-2382.088,-362.1027;Inherit;False;1183;RimPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1202;-2416.57,-612.0524;Inherit;False;1196;SpecularIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1222;-2392.57,-771.053;Inherit;False;1184;SpecularPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;1205;315.1195,-1112.697;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1220;-2409.57,-846.053;Inherit;False;1187;SpecularDistance;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1207;-2421.088,-117.1026;Inherit;False;1177;RimShadowPower;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1212;-1145.421,-1233.366;Inherit;False;1195;Rainbow;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1201;-2405.57,-1079.053;Inherit;False;1192;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1218;-2414.088,-281.1027;Inherit;False;1182;RimSmoothness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1208;-2384.048,-448.1217;Inherit;False;1179;RimScale;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1200;-2424.088,-198.1026;Inherit;False;1189;RimShadowOffset;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1219;-2391.245,-924.4753;Inherit;False;1178;SpecularColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1225;-1972.993,-959.665;Inherit;False;CustomLighting;-1;;579;6ebff8702ed09a04ca8e87b513c2bed4;0;19;36;COLOR;1,1,1,0;False;44;COLOR;0,0,0,0;False;53;FLOAT;0;False;84;FLOAT;1;False;93;FLOAT;1;False;122;FLOAT;0;False;136;COLOR;1,1,1,0;False;138;FLOAT;0;False;137;FLOAT;8;False;140;FLOAT;0;False;141;FLOAT;0.2;False;146;COLOR;1,1,1,0;False;147;FLOAT;1;False;148;FLOAT;5;False;149;FLOAT;0;False;155;FLOAT;0;False;156;FLOAT;1;False;150;FLOAT;0.2;False;161;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1223;460.1307,-1109.573;Inherit;False;Highlight;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1224;-865.4662,-1329.9;Inherit;False;Property;_HighlightType;Highlight Type;43;0;Create;True;0;0;0;False;3;ShowIf(Advanced);Header(Highlight);Space;False;0;0;0;True;;KeywordEnum;3;SingleColor;Rainbow;CustomGradient;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1228;-1200.851,-356.0258;Inherit;False;1223;Highlight;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1226;-1532.8,-849.6938;Inherit;False;BasicShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1227;-532.8409,-1325.338;Inherit;False;HighlightColor;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1234;-1205.835,-518.3146;Inherit;False;1226;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.OneMinusNode;1230;-1003.851,-364.0258;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1231;-1233.835,-739.3147;Inherit;False;1227;HighlightColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1233;-1218.474,-640.1881;Inherit;False;InstancedProperty;_HighlightValue;Highlight Value;55;0;Create;True;0;0;0;False;1;ShowIf(Advanced);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1229;-1219.451,-839.1111;Inherit;False;1223;Highlight;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1232;-1211.851,-184.0257;Inherit;False;1227;HighlightColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1237;-1227.386,-962.7288;Inherit;False;1226;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1235;-983.835,-822.3147;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.BreakToComponentsNode;1239;-888.1095,-663.9353;Inherit;False;COLOR;1;0;COLOR;0,0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1236;-838.818,-438.3287;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1238;-960.8506,-266.0257;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.WireNode;1240;-855.3683,-734.9055;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1241;-828.4283,-876.0906;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1243;-606.8507,-397.0258;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1242;-705.1095,-650.9353;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1244;-3750.481,-1462.516;Inherit;False;1191.992;762.0909;Comment;8;1259;1257;1255;1254;1253;1252;1251;1250;Lite Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.LerpOp;1245;-442.0013,-509.9156;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;1247;-492.8719,-951.9373;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1246;-649.1449,-140.8626;Inherit;False;InstancedProperty;_HighlightOperation;Highlight Operation;46;1;[Enum];Create;True;0;2;Additive;0;Blend;1;0;False;1;ShowIf(Advanced);False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1249;-77.83531,-773.3147;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1250;-3623.28,-1093.653;Inherit;False;1180;RampSmooth;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1254;-3641.28,-1019.653;Inherit;False;1192;ShadowAmount;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1251;-3614.847,-1256.945;Inherit;False;1193;ShadowColor;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1252;-3669.28,-937.6531;Inherit;False;1186;ExtraShadowIntensity;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1255;-3632.28,-1171.653;Inherit;False;1194;RampThreshold;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1253;-3604.742,-1346.216;Inherit;False;1198;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;1248;-4688.372,-1345.557;Inherit;False;873.0525;350.1234;Comment;2;1262;1256;Unlit Shading;1,1,1,1;0;0
Node;AmplifyShaderEditor.FunctionNode;1257;-3279.35,-1228.741;Inherit;False;Diffuse;-1;;583;73ca03b702fa91b46929c8e4029eac0f;0;6;3;COLOR;1,1,1,0;False;4;COLOR;0,0,0,0;False;17;FLOAT;0;False;18;FLOAT;1;False;10;FLOAT;1;False;15;FLOAT;1;False;2;COLOR;0;FLOAT;25
Node;AmplifyShaderEditor.GetLocalVarNode;1256;-4592.521,-1215.557;Inherit;False;1198;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.SaturateNode;1258;121.3612,-775.3164;Inherit;False;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1260;325.1246,-774.5918;Inherit;False;AdvancedShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;1261;-2646.696,-3054.472;Inherit;False;2552.716;573.7571;Comment;16;1296;1295;1294;1292;1291;1290;1289;1287;1283;1280;1276;1272;1266;1265;1264;1263;Color Correction;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1262;-4165.319,-1215.694;Inherit;False;UnlitShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1259;-2878.643,-1227.952;Inherit;False;LiteShading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1265;-2628.696,-3013.694;Inherit;False;1226;BasicShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1264;-2631.795,-2759.294;Inherit;False;1260;AdvancedShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1263;-2624.696,-2849.693;Inherit;False;1262;UnlitShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1266;-2623.696,-2923.694;Inherit;False;1259;LiteShading;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.StaticSwitch;1272;-2337.896,-2935.894;Inherit;False;Property;_Shading;Shading;0;0;Create;True;0;0;0;False;2;Header(Main);Space;False;0;0;0;True;;KeywordEnum;4;Basic;Lite;Unlit;Advanced;Create;True;True;All;9;1;COLOR;0,0,0,0;False;0;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;COLOR;0,0,0,0;False;4;COLOR;0,0,0,0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;COLOR;0,0,0,0;False;8;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1268;-3751.353,-2290.006;Inherit;False;InstancedProperty;_Brightness;Brightness;57;0;Create;True;0;0;0;False;0;False;0;1;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1271;-3752.021,-2374.99;Inherit;False;Global;Global_Brightness;Global_Brightness;17;0;Create;True;0;0;0;False;0;False;1;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1267;-3751.675,-2487.839;Inherit;False;InstancedProperty;_Contrast;Contrast;56;0;Create;True;0;0;0;False;2;Header(Color Correction);Space;False;1;0;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1269;-3754.968,-2578.096;Inherit;False;Global;Global_Contrast;Global_Contrast;16;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1270;-3754.461,-1829.058;Inherit;False;InstancedProperty;_HueShift;Hue Shift;60;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1274;-3372.968,-2536.096;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1278;-3436.771,-1831.494;Inherit;False;HueShift;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1275;-3365.968,-2348.094;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1273;-3749.021,-2200.99;Inherit;False;Global;Global_Saturation;Global_Saturation;18;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1277;-3750.642,-2121.902;Inherit;False;InstancedProperty;_Saturation;Saturation;58;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1276;-1975.175,-2878.718;Inherit;False;Shading;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;1279;-3754.132,-1945.034;Inherit;False;InstancedProperty;_Gamma;Gamma;59;0;Create;True;0;0;0;False;0;False;1;0;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1284;-3753.021,-2029.99;Inherit;False;Global;Global_Gamma;Global_Gamma;19;0;Create;True;0;0;0;False;0;False;0;1;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.GammaToLinearNode;1280;-1716.991,-2864.041;Inherit;False;0;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1282;-3116.309,-2352.465;Inherit;False;Brightness;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1283;-1744.881,-2746.04;Inherit;False;1278;HueShift;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1285;-3359.968,-2185.095;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1281;-3118.875,-2518.639;Inherit;False;Contrast;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1005;-2633.993,-2386.458;Inherit;False;893.4163;333;Comment;4;1009;1008;1007;1006;Outline;1,1,1,1;0;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1288;-3351.021,-1991.989;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1287;-1338.99,-2657.161;Inherit;False;1282;Brightness;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1286;-3118.309,-2194.465;Inherit;False;Saturation;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1289;-1471.991,-2831.562;Inherit;False;HueShift;-1;;584;7bf085d763c41b347b965962bb17edb3;0;2;1;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;1290;-1330.332,-2748.183;Inherit;False;1281;Contrast;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1006;-2538.993,-2162.458;Inherit;False;Property;_OutlineWidth;Outline Width;28;0;Create;True;0;0;0;False;1;;False;0.01;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;1009;-2577.993,-2343.458;Inherit;False;Property;_OutlineColor;Outline Color;24;0;Create;True;0;0;0;False;2;Header(Outline);Space;False;0,0,0,1;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;1293;-3128.346,-1999.461;Inherit;False;Gamma;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OutlineNode;1007;-2199.785,-2278.468;Inherit;False;0;True;None;0;0;Front;True;True;True;True;0;False;;3;0;FLOAT3;0,0,0;False;2;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;1291;-973.6978,-2694.472;Inherit;False;1286;Saturation;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1292;-1066.673,-2827.573;Inherit;False;ContrastAndBrightness;-1;;585;724e85c55bc653742b4bde12565a05c1;0;3;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;6;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1295;-727.068,-2807.573;Inherit;False;SaturateColor;-1;;586;e43b9161afcb39847ad151c18bc15089;0;2;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.GetLocalVarNode;1294;-685.7318,-2693.797;Inherit;False;1293;Gamma;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1008;-1954.578,-2277.211;Inherit;False;Outline;-1;True;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;1010;-79.83075,-2622.035;Inherit;False;1008;Outline;1;0;OBJECT;;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FunctionNode;1296;-406.6642,-2806.427;Inherit;False;GammaCorrection;-1;;587;2496b24f9fa761046bab208002f25f7b;0;2;7;COLOR;0,0,0,0;False;5;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;1004;254.8048,-2950.825;Half;False;True;-1;2;PinpinMaterialEditor;0;0;CustomLighting;Pinpin/CustomLighting/Outline;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;1013;0;1012;0
WireConnection;1018;13;1014;0
WireConnection;1018;8;1015;0
WireConnection;1020;13;1016;0
WireConnection;1020;8;1017;0
WireConnection;1025;0;1018;68
WireConnection;1025;1;1020;68
WireConnection;1024;13;1019;0
WireConnection;1024;8;1021;0
WireConnection;1029;13;1023;0
WireConnection;1029;8;1022;0
WireConnection;1026;0;1025;0
WireConnection;1026;1;1024;68
WireConnection;1033;13;1027;0
WireConnection;1033;8;1028;0
WireConnection;1031;0;1026;0
WireConnection;1031;1;1029;68
WireConnection;1038;13;1032;0
WireConnection;1038;8;1030;0
WireConnection;1035;0;1031;0
WireConnection;1035;1;1033;68
WireConnection;1042;13;1034;0
WireConnection;1042;8;1036;0
WireConnection;1041;0;1035;0
WireConnection;1041;1;1038;68
WireConnection;1045;13;1040;0
WireConnection;1045;8;1039;0
WireConnection;1044;0;1041;0
WireConnection;1044;1;1042;68
WireConnection;1049;0;1043;1
WireConnection;1049;1;1043;2
WireConnection;1053;13;1046;0
WireConnection;1053;8;1050;0
WireConnection;1057;0;1044;0
WireConnection;1057;1;1045;68
WireConnection;1055;0;1049;0
WireConnection;1055;1;1047;0
WireConnection;1056;0;1051;0
WireConnection;1061;0;1055;0
WireConnection;1061;2;1056;0
WireConnection;1058;0;1057;0
WireConnection;1058;1;1053;68
WireConnection;1059;13;1054;0
WireConnection;1059;8;1052;0
WireConnection;1065;0;1064;0
WireConnection;1066;0;1061;0
WireConnection;1071;0;1063;0
WireConnection;1067;13;1062;0
WireConnection;1067;8;1060;0
WireConnection;1069;0;1058;0
WireConnection;1069;1;1059;68
WireConnection;1073;0;1069;0
WireConnection;1073;1;1067;68
WireConnection;1072;13;1068;0
WireConnection;1072;8;1070;0
WireConnection;1076;0;1065;0
WireConnection;1076;1;1065;2
WireConnection;1078;0;1065;0
WireConnection;1078;1;1065;1
WireConnection;1079;0;1066;1
WireConnection;1079;1;1071;0
WireConnection;1080;0;1073;0
WireConnection;1080;1;1072;68
WireConnection;1082;0;1079;0
WireConnection;1085;13;1075;0
WireConnection;1085;8;1074;0
WireConnection;1084;0;1076;0
WireConnection;1084;1;1078;0
WireConnection;1084;2;1077;0
WireConnection;1093;13;1086;0
WireConnection;1093;8;1087;0
WireConnection;1091;0;1080;0
WireConnection;1091;1;1085;68
WireConnection;1088;1;1083;0
WireConnection;1088;0;1084;0
WireConnection;1095;0;1088;0
WireConnection;1094;1;1089;0
WireConnection;1100;13;1090;0
WireConnection;1100;8;1092;0
WireConnection;1098;0;1091;0
WireConnection;1098;1;1093;68
WireConnection;1104;0;1098;0
WireConnection;1104;1;1100;68
WireConnection;1105;13;1099;0
WireConnection;1105;8;1097;0
WireConnection;1102;1;1094;6
WireConnection;1102;2;1096;0
WireConnection;1107;0;1104;0
WireConnection;1107;1;1105;68
WireConnection;1109;1;1102;0
WireConnection;1109;2;1101;0
WireConnection;1108;0;1103;0
WireConnection;1108;1;1106;0
WireConnection;1112;0;1109;0
WireConnection;1110;1;1108;0
WireConnection;1110;0;1107;0
WireConnection;1115;0;1110;0
WireConnection;1116;7;1112;0
WireConnection;1116;5;1113;0
WireConnection;1151;1;1114;0
WireConnection;1149;0;1116;0
WireConnection;1162;1;1138;0
WireConnection;1162;0;1124;0
WireConnection;1176;1;1142;0
WireConnection;1176;0;1153;0
WireConnection;1164;1;1151;0
WireConnection;1158;0;1139;0
WireConnection;1158;1;1145;0
WireConnection;1155;1;1129;0
WireConnection;1155;0;1152;0
WireConnection;1163;1;1123;0
WireConnection;1163;0;1122;0
WireConnection;1171;1;1119;0
WireConnection;1171;0;1132;0
WireConnection;1172;1;1130;0
WireConnection;1172;0;1128;0
WireConnection;1167;0;1149;0
WireConnection;1167;1;1149;1
WireConnection;1167;2;1149;2
WireConnection;1157;1;1147;0
WireConnection;1157;0;1121;0
WireConnection;1169;1;1146;0
WireConnection;1169;0;1141;0
WireConnection;1166;1;1125;0
WireConnection;1166;0;1131;0
WireConnection;1174;1;1140;0
WireConnection;1174;0;1136;0
WireConnection;1173;1;1120;0
WireConnection;1173;0;1126;0
WireConnection;1160;1;1137;0
WireConnection;1160;0;1133;0
WireConnection;1159;1;1148;0
WireConnection;1159;0;1150;0
WireConnection;1154;1;1127;0
WireConnection;1154;0;1135;0
WireConnection;1168;1;1144;0
WireConnection;1168;0;1134;0
WireConnection;1186;0;1157;0
WireConnection;1179;0;1166;0
WireConnection;1194;0;1173;0
WireConnection;1185;0;1160;0
WireConnection;1178;0;1170;0
WireConnection;1197;0;1162;0
WireConnection;1182;0;1163;0
WireConnection;1177;0;1159;0
WireConnection;1189;0;1169;0
WireConnection;1191;2;1156;0
WireConnection;1191;3;1175;0
WireConnection;1187;0;1154;0
WireConnection;1188;0;1161;0
WireConnection;1190;0;1164;0
WireConnection;1198;0;1158;0
WireConnection;1184;0;1168;0
WireConnection;1193;0;1165;0
WireConnection;1192;0;1172;0
WireConnection;1195;0;1167;0
WireConnection;1199;0;1176;0
WireConnection;1183;0;1155;0
WireConnection;1180;0;1174;0
WireConnection;1196;0;1171;0
WireConnection;1205;0;1191;0
WireConnection;1225;36;1215;0
WireConnection;1225;44;1210;0
WireConnection;1225;53;1209;0
WireConnection;1225;84;1216;0
WireConnection;1225;93;1201;0
WireConnection;1225;122;1214;0
WireConnection;1225;136;1219;0
WireConnection;1225;138;1220;0
WireConnection;1225;137;1222;0
WireConnection;1225;140;1203;0
WireConnection;1225;141;1202;0
WireConnection;1225;146;1213;0
WireConnection;1225;147;1208;0
WireConnection;1225;148;1217;0
WireConnection;1225;149;1218;0
WireConnection;1225;155;1200;0
WireConnection;1225;156;1207;0
WireConnection;1225;150;1204;0
WireConnection;1225;161;1211;0
WireConnection;1223;0;1205;0
WireConnection;1224;1;1206;0
WireConnection;1224;0;1212;0
WireConnection;1224;2;1221;0
WireConnection;1226;0;1225;0
WireConnection;1227;0;1224;0
WireConnection;1230;0;1228;0
WireConnection;1235;0;1229;0
WireConnection;1235;1;1231;0
WireConnection;1239;0;1231;0
WireConnection;1236;0;1234;0
WireConnection;1236;1;1230;0
WireConnection;1238;0;1228;0
WireConnection;1238;1;1232;0
WireConnection;1240;0;1233;0
WireConnection;1241;0;1237;0
WireConnection;1241;1;1235;0
WireConnection;1243;0;1236;0
WireConnection;1243;1;1238;0
WireConnection;1242;0;1240;0
WireConnection;1242;1;1239;3
WireConnection;1245;0;1234;0
WireConnection;1245;1;1243;0
WireConnection;1245;2;1242;0
WireConnection;1247;0;1237;0
WireConnection;1247;1;1241;0
WireConnection;1247;2;1242;0
WireConnection;1249;0;1247;0
WireConnection;1249;1;1245;0
WireConnection;1249;2;1246;0
WireConnection;1257;3;1253;0
WireConnection;1257;4;1251;0
WireConnection;1257;17;1255;0
WireConnection;1257;18;1250;0
WireConnection;1257;10;1254;0
WireConnection;1257;15;1252;0
WireConnection;1258;0;1249;0
WireConnection;1260;0;1258;0
WireConnection;1262;0;1256;0
WireConnection;1259;0;1257;0
WireConnection;1272;1;1265;0
WireConnection;1272;0;1266;0
WireConnection;1272;2;1263;0
WireConnection;1272;3;1264;0
WireConnection;1274;0;1269;0
WireConnection;1274;1;1267;0
WireConnection;1278;0;1270;0
WireConnection;1275;0;1271;0
WireConnection;1275;1;1268;0
WireConnection;1276;0;1272;0
WireConnection;1280;0;1276;0
WireConnection;1282;0;1275;0
WireConnection;1285;0;1273;0
WireConnection;1285;1;1277;0
WireConnection;1281;0;1274;0
WireConnection;1288;0;1284;0
WireConnection;1288;1;1279;0
WireConnection;1286;0;1285;0
WireConnection;1289;1;1280;0
WireConnection;1289;5;1283;0
WireConnection;1293;0;1288;0
WireConnection;1007;0;1009;0
WireConnection;1007;1;1006;0
WireConnection;1292;1;1289;0
WireConnection;1292;2;1290;0
WireConnection;1292;6;1287;0
WireConnection;1295;1;1292;0
WireConnection;1295;2;1291;0
WireConnection;1008;0;1007;0
WireConnection;1296;7;1295;0
WireConnection;1296;5;1294;0
WireConnection;1004;13;1296;0
WireConnection;1004;11;1010;0
ASEEND*/
//CHKSM=17BE8496733FE08886A5C04A706E2B99549F8D64