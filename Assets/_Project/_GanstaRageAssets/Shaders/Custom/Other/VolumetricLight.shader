// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "VolumetricLight"
{
	Properties
	{
		_Power("Power", Float) = 1
		_Color("Color", Color) = (1,1,1,1)
		_TimeMult("TimeMult", Float) = 1
		_WorldPosMult("WorldPosMult", Float) = 1
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Transparent"  "Queue" = "Transparent+0" "IgnoreProjector" = "True" "IsEmissive" = "true"  }
		Cull Back
		CGPROGRAM
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma surface surf Unlit alpha:fade keepalpha noshadow 
		struct Input
		{
			float2 uv_texcoord;
			float3 worldPos;
			float3 worldNormal;
		};

		uniform float4 _Color;
		uniform float _WorldPosMult;
		uniform float _TimeMult;
		uniform float _Power;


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


		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			o.Emission = _Color.rgb;
			float4 transform17 = mul(unity_ObjectToWorld,float4( 0,0,0,1 ));
			float dotResult4_g2 = dot( transform17.xy , float2( 12.9898,78.233 ) );
			float lerpResult10_g2 = lerp( 0.0 , 100.0 , frac( ( sin( dotResult4_g2 ) * 43758.55 ) ));
			float2 temp_cast_2 = (( ( lerpResult10_g2 * _WorldPosMult ) + ( _TimeMult * _Time.y ) )).xx;
			float2 uv_TexCoord4 = i.uv_texcoord * float2( 0,0 ) + temp_cast_2;
			float simplePerlin2D3 = snoise( uv_TexCoord4 );
			simplePerlin2D3 = simplePerlin2D3*0.5 + 0.5;
			float3 ase_worldPos = i.worldPos;
			float3 ase_worldViewDir = normalize( UnityWorldSpaceViewDir( ase_worldPos ) );
			float3 ase_worldNormal = i.worldNormal;
			float fresnelNdotV6 = dot( ase_worldNormal, ase_worldViewDir );
			float fresnelNode6 = ( 0.04 + 1.12 * pow( 1.0 - fresnelNdotV6, 0.76 ) );
			float clampResult9 = clamp( ( simplePerlin2D3 * ( 1.0 - fresnelNode6 ) ) , 0.0 , 0.17 );
			float cos4_g3 = cos( radians( 0.0 ) );
			float sin4_g3 = sin( radians( 0.0 ) );
			float2 rotator4_g3 = mul( i.uv_texcoord - float2( 0.5,0.5 ) , float2x2( cos4_g3 , -sin4_g3 , sin4_g3 , cos4_g3 )) + float2( 0.5,0.5 );
			float smoothstepResult18_g3 = smoothstep( 0.0 , 1.0 , ( rotator4_g3.y + 0.0 ));
			float4 lerpResult10_g3 = lerp( float4( 1,1,1,0 ) , float4( 0,0,0,0 ) , smoothstepResult18_g3);
			float4 clampResult13 = clamp( ( clampResult9 * _Power * lerpResult10_g3 ) , float4( 0,0,0,0 ) , float4( 1,1,1,1 ) );
			o.Alpha = clampResult13.r;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=19105
Node;AmplifyShaderEditor.ObjectToWorldTransfNode;17;-1437.689,107.2756;Inherit;False;1;0;FLOAT4;0,0,0,1;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;23;-1287.857,299.4493;Inherit;False;Property;_WorldPosMult;WorldPosMult;3;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;20;-1302.857,416.4493;Inherit;False;Property;_TimeMult;TimeMult;2;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;16;-1180.232,103.2284;Inherit;False;Random Range;-1;;2;7b754edb8aebbfb4a9ace907af661cfc;0;3;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT;100;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;2;-1319.935,572.2039;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;22;-1057.857,288.4493;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;21;-1067.857,470.4493;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;19;-883.7889,346.6075;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FresnelNode;6;-801.8818,603.9949;Inherit;True;Standard;WorldNormal;ViewDir;False;False;5;0;FLOAT3;0,0,1;False;4;FLOAT3;0,0,0;False;1;FLOAT;0.04;False;2;FLOAT;1.12;False;3;FLOAT;0.76;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;4;-747.6207,321.415;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.NoiseGeneratorNode;3;-510.653,273.2079;Inherit;True;Simplex2D;True;False;2;0;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;8;-477.0764,598.6374;Inherit;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;7;-191.9236,277.3087;Inherit;True;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ClampOpNode;9;45.76199,256.1721;Inherit;True;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0.17;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;10;82.70151,472.6358;Inherit;False;Property;_Power;Power;0;0;Create;True;0;0;0;False;0;False;1;3.66;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;12;-24.52686,547.8804;Inherit;True;Gradient;-1;;3;e383292ca7f924c408e47c43b5776f35;0;6;15;FLOAT2;0,0;False;12;COLOR;0,0,0,0;False;11;COLOR;1,1,1,0;False;14;FLOAT;0;False;19;FLOAT;0;False;13;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;11;352.637,219.9682;Inherit;True;3;3;0;FLOAT;0;False;1;FLOAT;0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;15;446.7094,-8.057724;Inherit;False;Property;_Color;Color;1;0;Create;True;0;0;0;False;0;False;1,1,1,1;1,0.9581664,0.8066038,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ClampOpNode;13;554.1594,225.6812;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;1,1,1,1;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;768.0018,-25.33846;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;VolumetricLight;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;False;False;False;False;False;False;Back;0;False;;7;False;;False;0;False;;0;False;;False;0;Transparent;0.5;True;False;0;False;Transparent;;Transparent;All;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;15;10;25;False;0.5;False;2;5;False;;10;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.1;False;;0;False;;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;16;1;17;0
WireConnection;22;0;16;0
WireConnection;22;1;23;0
WireConnection;21;0;20;0
WireConnection;21;1;2;0
WireConnection;19;0;22;0
WireConnection;19;1;21;0
WireConnection;4;1;19;0
WireConnection;3;0;4;0
WireConnection;8;0;6;0
WireConnection;7;0;3;0
WireConnection;7;1;8;0
WireConnection;9;0;7;0
WireConnection;11;0;9;0
WireConnection;11;1;10;0
WireConnection;11;2;12;0
WireConnection;13;0;11;0
WireConnection;0;2;15;0
WireConnection;0;9;13;0
ASEEND*/
//CHKSM=16283CC31FEBED604EB7D6F1DC17E7CFD88DA60D