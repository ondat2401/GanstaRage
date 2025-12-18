// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/Other/Flag"
{
	Properties
	{
		_WindScale("WindScale", Float) = 5
		_WindSpeed("WindSpeed", Float) = 0
		_WindAxis("WindAxis", Vector) = (0,4.04,-0.46,0)
		_Icon("Icon", 2D) = "white" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Opaque"  "Queue" = "Geometry+0" "IsEmissive" = "true"  }
		Cull Back
		CGPROGRAM
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma surface surf Unlit keepalpha addshadow fullforwardshadows vertex:vertexDataFunc 
		struct Input
		{
			float2 uv_texcoord;
		};

		uniform half _WindScale;
		uniform half _WindSpeed;
		uniform half3 _WindAxis;
		uniform sampler2D _Icon;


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


		void vertexDataFunc( inout appdata_full v, out Input o )
		{
			UNITY_INITIALIZE_OUTPUT( Input, o );
			half2 temp_cast_0 = (_WindScale).xx;
			half mulTime1010 = _Time.y * _WindSpeed;
			half2 temp_cast_1 = (mulTime1010).xx;
			float2 uv2_TexCoord1006 = v.texcoord1.xy * temp_cast_0 + temp_cast_1;
			half simplePerlin2D1005 = snoise( uv2_TexCoord1006 );
			simplePerlin2D1005 = simplePerlin2D1005*0.5 + 0.5;
			float cos4_g542 = cos( radians( 90.0 ) );
			float sin4_g542 = sin( radians( 90.0 ) );
			half2 rotator4_g542 = mul( v.texcoord1.xy - float2( 0.5,0.5 ) , float2x2( cos4_g542 , -sin4_g542 , sin4_g542 , cos4_g542 )) + float2( 0.5,0.5 );
			half smoothstepResult18_g542 = smoothstep( 0.0 , 1.0 , ( rotator4_g542.y + 0.0 ));
			half4 lerpResult10_g542 = lerp( float4( 1,1,1,0 ) , float4( 0,0,0,0 ) , smoothstepResult18_g542);
			v.vertex.xyz += ( ( (-1.0 + (simplePerlin2D1005 - 0.0) * (1.0 - -1.0) / (1.0 - 0.0)) * lerpResult10_g542 ) * half4( _WindAxis , 0.0 ) ).rgb;
			v.vertex.w = 1;
		}

		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			o.Emission = tex2D( _Icon, i.uv_texcoord ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "PinpinMaterialEditor"
}
/*ASEBEGIN
Version=19105
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;1004;1284.343,-1529.972;Half;False;True;-1;2;PinpinMaterialEditor;0;0;Unlit;Pinpin/Other/Flag;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Opaque;0.5;True;True;0;False;Opaque;;Geometry;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;True;0;0;False;;0;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1030;688.9393,-1565.737;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;1022;906.6788,-1573.311;Inherit;True;Property;_Icon;Icon;3;0;Create;True;0;0;0;False;0;False;-1;None;None;True;1;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1014;994.8683,-1113.431;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT3;0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1012;-57.99031,-766.1722;Inherit;False;1;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.FunctionNode;1008;199.2325,-796.9081;Inherit;True;Gradient;-1;;542;e383292ca7f924c408e47c43b5776f35;0;6;15;FLOAT2;0,0;False;12;COLOR;0,0,0,0;False;11;COLOR;1,1,1,0;False;14;FLOAT;0;False;19;FLOAT;0;False;13;FLOAT;90;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1033;573.5228,-1101.212;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.Vector3Node;1013;705.3752,-908.5594;Inherit;False;Property;_WindAxis;WindAxis;2;0;Create;True;0;0;0;False;0;False;0,4.04,-0.46;0,0,0;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RangedFloatNode;1011;-1315.267,-1078.7;Inherit;False;Property;_WindSpeed;WindSpeed;1;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1007;-825.1411,-1174.777;Inherit;False;Property;_WindScale;WindScale;0;0;Create;True;0;0;0;False;0;False;5;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;1010;-1117.267,-1078.7;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1006;-531.9785,-1126.843;Inherit;False;1;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;5,5;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.NoiseGeneratorNode;1005;-302.4946,-1135.651;Inherit;True;Simplex2D;True;False;2;0;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.TFHCRemapNode;1034;75.401,-1119.539;Inherit;False;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;-1;False;4;FLOAT;1;False;1;FLOAT;0
WireConnection;1004;2;1022;0
WireConnection;1004;11;1014;0
WireConnection;1022;1;1030;0
WireConnection;1014;0;1033;0
WireConnection;1014;1;1013;0
WireConnection;1008;15;1012;0
WireConnection;1033;0;1034;0
WireConnection;1033;1;1008;0
WireConnection;1010;0;1011;0
WireConnection;1006;0;1007;0
WireConnection;1006;1;1010;0
WireConnection;1005;0;1006;0
WireConnection;1034;0;1005;0
ASEEND*/
//CHKSM=516CE08BA68663CF5B282FA4B3917755B942D920