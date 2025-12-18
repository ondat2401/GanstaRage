// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/Skybox/Procedural"
{
	Properties
	{
		[Gradient]_Gradient("Gradient", 2D) = "white" {}
		_Angle("Angle", Range( -180 , 180)) = 0
		[Space(10)]_Contrast("Contrast", Range( 0 , 2)) = 1
		_Brightness("Brightness", Range( -1 , 1)) = 1
		_Saturation("Saturation", Range( 0 , 2)) = 1
		_Gamma("Gamma", Range( -1 , 3)) = 1
		_HueShift("Hue Shift", Range( 0 , 1)) = 0

	}
	
	SubShader
	{
		
		
		Tags { "RenderType"="Background" "Queue"="Background" }
	LOD 100

		CGINCLUDE
		#pragma target 3.0
		ENDCG
		Blend Off
		AlphaToMask Off
		Cull Off
		ColorMask RGBA
		ZWrite Off
		ZTest LEqual
		Offset 0 , 0
		
		
		
		Pass
		{
			Name "Unlit"

			CGPROGRAM

			

			#ifndef UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX
			//only defining to not throw compilation error over Unity 5.5
			#define UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(input)
			#endif
			#pragma vertex vert
			#pragma fragment frag
			#pragma multi_compile_instancing
			#include "UnityCG.cginc"
			#pragma fragmentoption ARB_precision_hint_fastest


			struct appdata
			{
				float4 vertex : POSITION;
				float4 color : COLOR;
				float4 ase_texcoord : TEXCOORD0;
				UNITY_VERTEX_INPUT_INSTANCE_ID
			};
			
			struct v2f
			{
				float4 vertex : SV_POSITION;
				#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				float3 worldPos : TEXCOORD0;
				#endif
				float4 ase_texcoord1 : TEXCOORD1;
				UNITY_VERTEX_INPUT_INSTANCE_ID
				UNITY_VERTEX_OUTPUT_STEREO
			};

			uniform half _Contrast;
			uniform half _HueShift;
			uniform sampler2D _Gradient;
			uniform half _Angle;
			uniform half _Brightness;
			uniform half _Saturation;
			uniform half _Gamma;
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

			
			v2f vert ( appdata v )
			{
				v2f o;
				UNITY_SETUP_INSTANCE_ID(v);
				UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
				UNITY_TRANSFER_INSTANCE_ID(v, o);

				o.ase_texcoord1.xy = v.ase_texcoord.xy;
				
				//setting value to unused interpolator channels and avoid initialization warnings
				o.ase_texcoord1.zw = 0;
				float3 vertexValue = float3(0, 0, 0);
				#if ASE_ABSOLUTE_VERTEX_POS
				vertexValue = v.vertex.xyz;
				#endif
				vertexValue = vertexValue;
				#if ASE_ABSOLUTE_VERTEX_POS
				v.vertex.xyz = vertexValue;
				#else
				v.vertex.xyz += vertexValue;
				#endif
				o.vertex = UnityObjectToClipPos(v.vertex);

				#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				o.worldPos = mul(unity_ObjectToWorld, v.vertex).xyz;
				#endif
				return o;
			}
			
			fixed4 frag (v2f i ) : SV_Target
			{
				UNITY_SETUP_INSTANCE_ID(i);
				UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(i);
				fixed4 finalColor;
				#ifdef ASE_NEEDS_FRAG_WORLD_POSITION
				float3 WorldPosition = i.worldPos;
				#endif
				half2 appendResult80 = (half2(i.ase_texcoord1.xy.y , i.ase_texcoord1.xy.x));
				float cos81 = cos( radians( _Angle ) );
				float sin81 = sin( radians( _Angle ) );
				half2 rotator81 = mul( ( ( appendResult80 + float2( 1,1 ) ) * float2( 0.5,0.5 ) ) - float2( 0.5,0.5 ) , float2x2( cos81 , -sin81 , sin81 , cos81 )) + float2( 0.5,0.5 );
				half3 hsvTorgb2_g6 = RGBToHSV( saturate( tex2D( _Gradient, rotator81 ) ).rgb );
				half3 hsvTorgb3_g6 = HSVToRGB( half3(( _HueShift + hsvTorgb2_g6.x ),hsvTorgb2_g6.y,hsvTorgb2_g6.z) );
				half4 temp_output_1_0_g7 = saturate( ( ( ( _Contrast * ( half4( hsvTorgb3_g6 , 0.0 ) + -0.5 ) ) + 0.5 ) + _Brightness ) );
				half dotResult7_g7 = dot( temp_output_1_0_g7 , half4( half3(0.299,0.587,0.114) , 0.0 ) );
				half4 temp_cast_3 = (dotResult7_g7).xxxx;
				half4 lerpResult9_g7 = lerp( temp_cast_3 , temp_output_1_0_g7 , _Saturation);
				half4 temp_output_7_0_g9 = saturate( lerpResult9_g7 );
				half3 linearToGamma3_g9 = LinearToGammaSpace( temp_output_7_0_g9.rgb );
				half4 lerpResult1_g9 = lerp( temp_output_7_0_g9 , half4( linearToGamma3_g9 , 0.0 ) , _Gamma);
				
				
				finalColor = saturate( lerpResult1_g9 );
				return finalColor;
			}
			ENDCG
		}
	}
	CustomEditor "ASEMaterialInspector"
	
	Fallback Off
}
/*ASEBEGIN
Version=19105
Node;AmplifyShaderEditor.TexturePropertyNode;78;1126.047,-873.9782;Inherit;True;Property;_Gradient;Gradient;0;0;Create;True;0;0;0;False;1;Gradient;False;None;e243597d9f3fa2342abc9f50cf4e695e;False;white;Auto;Texture2D;-1;0;2;SAMPLER2D;0;SAMPLERSTATE;1
Node;AmplifyShaderEditor.SamplerNode;77;1590.156,-838.9782;Inherit;True;Property;_TextureSample0;Texture Sample 0;10;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RadiansOpNode;82;952.9766,-523.3423;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TexCoordVertexDataNode;79;429.9771,-668.9898;Inherit;False;0;2;0;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;80;659.677,-646.7899;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;85;984.1039,-647.6873;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;84;820.9349,-644.2156;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;1,1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RotatorNode;81;1175.682,-644.4802;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;83;637.3151,-523.0691;Inherit;False;Property;_Angle;Angle;1;0;Create;True;0;0;0;False;0;False;0;0;-180;180;0;1;FLOAT;0
Node;AmplifyShaderEditor.SaturateNode;53;1952.411,-830.6774;Inherit;False;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;55;2163.205,-833.6566;Inherit;False;HueShift;-1;;6;7bf085d763c41b347b965962bb17edb3;0;2;1;COLOR;0,0,0,0;False;5;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.FunctionNode;56;2747.002,-823.3884;Inherit;False;SaturateColor;-1;;7;e43b9161afcb39847ad151c18bc15089;0;2;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.FunctionNode;87;3089.951,-810.6227;Inherit;False;GammaCorrection;-1;;9;2496b24f9fa761046bab208002f25f7b;0;2;7;COLOR;0,0,0,0;False;5;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;88;2848.144,-660.5188;Inherit;False;Property;_Gamma;Gamma;5;0;Create;True;0;0;0;False;0;False;1;1;-1;3;0;1;FLOAT;0
Node;AmplifyShaderEditor.TemplateMultiPassMasterNode;0;3433.062,-815.7957;Half;False;True;-1;2;ASEMaterialInspector;100;5;Pinpin/Skybox/Procedural;0770190933193b94aaa3065e307002fa;True;Unlit;0;0;Unlit;2;False;True;0;1;False;;0;False;;0;1;False;;0;False;;True;0;False;;0;False;;False;False;False;False;False;False;False;False;False;True;0;False;;False;True;2;False;;False;True;True;True;True;True;0;False;;False;False;False;False;False;False;False;True;False;255;False;;255;False;;255;False;;7;False;;1;False;;1;False;;1;False;;7;False;;1;False;;1;False;;1;False;;False;True;2;False;;True;3;False;;True;True;0;False;;0;False;;True;2;RenderType=Background=RenderType;Queue=Background=Queue=0;True;2;False;0;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;4;Include;;False;;Native;False;0;0;;Pragma;fragmentoption ARB_precision_hint_fastest;False;;Custom;False;0;0;;Pragma;vertex vert;False;;Custom;False;0;0;;Pragma;fragment frag;False;;Custom;False;0;0;;;0;0;Standard;1;Vertex Position,InvertActionOnDeselection;1;0;0;1;True;False;;False;0
Node;AmplifyShaderEditor.RangedFloatNode;57;2484.608,-663.1046;Inherit;False;Property;_Saturation;Saturation;4;0;Create;True;0;0;0;False;0;False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;58;1628.768,-600.4357;Inherit;False;Property;_HueShift;Hue Shift;6;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;61;2434.659,-836.9128;Inherit;False;ContrastAndBrightness;-1;;10;724e85c55bc653742b4bde12565a05c1;0;3;1;COLOR;1,1,1,0;False;2;FLOAT;1;False;6;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;86;2066.471,-661.4008;Inherit;False;Property;_Contrast;Contrast;2;0;Create;True;0;0;0;False;1;Space(10);False;1;1;0;2;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;62;2062.685,-571.6237;Inherit;False;Property;_Brightness;Brightness;3;0;Create;True;0;0;0;False;0;False;1;0;-1;1;0;1;FLOAT;0
WireConnection;77;0;78;0
WireConnection;77;1;81;0
WireConnection;82;0;83;0
WireConnection;80;0;79;2
WireConnection;80;1;79;1
WireConnection;85;0;84;0
WireConnection;84;0;80;0
WireConnection;81;0;85;0
WireConnection;81;2;82;0
WireConnection;53;0;77;0
WireConnection;55;1;53;0
WireConnection;55;5;58;0
WireConnection;56;1;61;0
WireConnection;56;2;57;0
WireConnection;87;7;56;0
WireConnection;87;5;88;0
WireConnection;0;0;87;0
WireConnection;61;1;55;0
WireConnection;61;2;86;0
WireConnection;61;6;62;0
ASEEND*/
//CHKSM=F9DC0E353A8DF6253FBFA09B7FC4873A8F548424