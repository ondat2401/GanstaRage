// Upgrade NOTE: upgraded instancing buffer 'PinpinCustomLightingGround' to new syntax.

// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/CustomLighting/Ground"
{
	Properties
	{
		_WorldTiling("World Tiling", Float) = 1
		_Gradient("Gradient", Float) = 4
		_GradientLenght("GradientLenght", Float) = 2
		_GradientColor("GradientColor", Color) = (0.7882353,0.9843137,1,1)
		[NoScaleOffset]_MainTex("MainTex", 2D) = "white" {}
		_EdgeColor("EdgeColor", Color) = (0.5377358,0.5377358,0.5377358,1)
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" }
		Cull Back
		CGINCLUDE
		#include "UnityPBSLighting.cginc"
		#include "UnityCG.cginc"
		#include "UnityShaderVariables.cginc"
		#include "Lighting.cginc"
		#pragma target 3.0
		#pragma multi_compile_instancing
		struct Input
		{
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

		uniform half4 _GradientColor;
		uniform half4 _EdgeColor;
		uniform sampler2D _MainTex;
		uniform half _GradientLenght;
		uniform half _Gradient;
		uniform half4 Global_Shadow_Color;
		uniform half Global_RampThreshold;
		uniform half Global_RampSmooth;
		uniform half Global_CastedShadowIntensity;
		uniform half Global_ShadowIntensity;
		uniform half4 Global_Sky_Color;
		uniform half4 Global_Ground_Color;

		UNITY_INSTANCING_BUFFER_START(PinpinCustomLightingGround)
			UNITY_DEFINE_INSTANCED_PROP(half, _WorldTiling)
#define _WorldTiling_arr PinpinCustomLightingGround
		UNITY_INSTANCING_BUFFER_END(PinpinCustomLightingGround)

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
			float3 ase_worldPos = i.worldPos;
			half _WorldTiling_Instance = UNITY_ACCESS_INSTANCED_PROP(_WorldTiling_arr, _WorldTiling);
			half3 break860 = ( ase_worldPos * _WorldTiling_Instance );
			half2 appendResult863 = (half2(break860.x , break860.z));
			half3 ase_worldNormal = i.worldNormal;
			half3 ase_vertexNormal = mul( unity_WorldToObject, float4( ase_worldNormal, 0 ) );
			ase_vertexNormal = normalize( ase_vertexNormal );
			half4 lerpResult1062 = lerp( _EdgeColor , tex2D( _MainTex, appendResult863 ) , ase_vertexNormal.y);
			half lerpResult2_g557 = lerp( 0.0 , 1.0 , ( ase_worldPos.y + _Gradient ));
			half smoothstepResult3_g557 = smoothstep( 0.0 , _GradientLenght , lerpResult2_g557);
			half4 lerpResult1_g557 = lerp( _GradientColor , lerpResult1062 , smoothstepResult3_g557);
			half4 Color183 = lerpResult1_g557;
			#if defined(LIGHTMAP_ON) && UNITY_VERSION < 560 //aseld
			half3 ase_worldlightDir = 0;
			#else //aseld
			half3 ase_worldlightDir = Unity_SafeNormalize( UnityWorldSpaceLightDir( ase_worldPos ) );
			#endif //aseld
			half3 ase_normWorldNormal = normalize( ase_worldNormal );
			half dotResult2_g553 = dot( ase_worldlightDir , ase_normWorldNormal );
			half temp_output_21_0_g553 = ( Global_RampThreshold + dotResult2_g553 );
			half clampResult19_g553 = clamp( temp_output_21_0_g553 , 0.0 , 1.0 );
			half saferPower20_g553 = abs( clampResult19_g553 );
			half lerpResult14_g553 = lerp( 1.0 , ase_lightAtten , Global_CastedShadowIntensity);
			#if defined(LIGHTMAP_ON) && ( UNITY_VERSION < 560 || ( defined(LIGHTMAP_SHADOW_MIXING) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SCREEN) ) )//aselc
			half4 ase_lightColor = 0;
			#else //aselc
			half4 ase_lightColor = _LightColor0;
			#endif //aselc
			half4 lerpResult9_g553 = lerp( Color183 , Global_Shadow_Color , ( ( 1.0 - saturate( ( ( saturate( pow( saferPower20_g553 , Global_RampSmooth ) ) * ( lerpResult14_g553 * ase_lightColor ) ) * ase_lightColor.a ) ) ) * Global_ShadowIntensity ));
			half dotResult31_g553 = dot( half3(0,1,0) , ase_normWorldNormal );
			half3 appendResult41_g553 = (half3(Global_Sky_Color.r , Global_Sky_Color.g , Global_Sky_Color.b));
			half dotResult49_g553 = dot( half3(0,-1,0) , ase_normWorldNormal );
			half3 appendResult54_g553 = (half3(Global_Ground_Color.r , Global_Ground_Color.g , Global_Ground_Color.b));
			c.rgb = saturate( ( ( lerpResult9_g553 + half4( ( saturate( ( ( dotResult31_g553 * 0.5 ) + 0.5 ) ) * ( appendResult41_g553 * Global_Sky_Color.a ) ) , 0.0 ) ) + half4( ( saturate( ( ( dotResult49_g553 * 0.5 ) + 0.5 ) ) * ( appendResult54_g553 * Global_Ground_Color.a ) ) , 0.0 ) ) ).rgb;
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
				float3 worldPos : TEXCOORD1;
				float3 worldNormal : TEXCOORD2;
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
				float3 worldPos = mul( unity_ObjectToWorld, v.vertex ).xyz;
				half3 worldNormal = UnityObjectToWorldNormal( v.normal );
				o.worldNormal = worldNormal;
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
Node;AmplifyShaderEditor.RegisterLocalVarNode;183;1098.839,-1963.086;Inherit;False;Color;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;1012;-124.4356,-1305.198;Inherit;False;Diffuse;-1;;553;73ca03b702fa91b46929c8e4029eac0f;0;6;3;COLOR;1,1,1,0;False;4;COLOR;0,0,0,0;False;17;FLOAT;0;False;18;FLOAT;1;False;10;FLOAT;1;False;15;FLOAT;1;False;2;COLOR;0;FLOAT;25
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;1004;1091.725,-1540.716;Half;False;True;-1;2;PinpinMaterialEditor;0;0;CustomLighting;Pinpin/CustomLighting/Ground;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
Node;AmplifyShaderEditor.ColorNode;1066;-863.533,-1340.04;Inherit;False;Global;Global_Shadow_Color;Global_Shadow_Color;24;0;Create;True;0;0;0;False;0;False;0,0,0,0;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;1067;-910.533,-1166.04;Inherit;False;Global;Global_RampThreshold;Global_RampThreshold;18;0;Create;True;0;0;0;False;0;False;0;0.195;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1068;-918.533,-1075.04;Inherit;False;Global;Global_RampSmooth;Global_RampSmooth;5;0;Create;True;0;0;0;False;0;False;1;0.83;0.01;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1069;-920.533,-993.04;Inherit;False;Global;Global_ShadowIntensity;Global_ShadowIntensity;7;0;Create;True;0;0;0;False;0;False;1;0.3;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1070;-916.533,-910.04;Inherit;False;Global;Global_CastedShadowIntensity;Global_CastedShadowIntensity;6;0;Create;True;0;0;0;False;1;ShowIf(Advanced, Basic, Lite);False;1;1;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;333;-463.9471,-1507.38;Inherit;False;183;Color;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.LerpOp;1062;270.4851,-1993.081;Inherit;True;3;0;COLOR;1,1,1,1;False;1;COLOR;1,1,1,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;1063;-141.4554,-2165.851;Inherit;False;Property;_EdgeColor;EdgeColor;6;0;Create;True;0;0;0;False;0;False;0.5377358,0.5377358,0.5377358,1;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.NormalVertexDataNode;1064;22.99749,-1867.409;Inherit;False;0;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;867;-1327.726,-1499.283;Inherit;False;InstancedProperty;_WorldTiling;World Tiling;0;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TexturePropertyNode;54;-858.3646,-2086.578;Inherit;True;Property;_MainTex;MainTex;5;1;[NoScaleOffset];Create;True;0;0;0;False;0;False;None;None;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.SamplerNode;611;-437.8083,-1992.058;Inherit;True;Property;_TextureSample2;Texture Sample 2;40;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TexCoordVertexDataNode;855;-826.9756,-1857.599;Inherit;False;0;2;0;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;863;-731.9236,-1687.085;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.BreakToComponentsNode;860;-929.9237,-1675.085;Inherit;False;FLOAT3;1;0;FLOAT3;0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;866;-1189.758,-1653.759;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.WorldPosInputsNode;858;-1415.923,-1653.086;Inherit;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.FunctionNode;1074;704.7494,-1936.909;Inherit;False;WorldGradient;1;;557;ac11c5f4bbecfbd44a0641d2e4df9690;0;1;9;COLOR;0,0,0,0;False;1;COLOR;0
WireConnection;183;0;1074;0
WireConnection;1012;3;333;0
WireConnection;1012;4;1066;0
WireConnection;1012;17;1067;0
WireConnection;1012;18;1068;0
WireConnection;1012;10;1069;0
WireConnection;1012;15;1070;0
WireConnection;1004;13;1012;0
WireConnection;1062;0;1063;0
WireConnection;1062;1;611;0
WireConnection;1062;2;1064;2
WireConnection;611;0;54;0
WireConnection;611;1;863;0
WireConnection;863;0;860;0
WireConnection;863;1;860;2
WireConnection;860;0;866;0
WireConnection;866;0;858;0
WireConnection;866;1;867;0
WireConnection;1074;9;1062;0
ASEEND*/
//CHKSM=AC84B889738BA9633B8C2C3A77130E4EC33E6863