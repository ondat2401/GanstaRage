// Made with Amplify Shader Editor v1.9.1.5
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Pinpin/Other/CustomWater"
{
	Properties
	{
		_SurfaceColor("SurfaceColor", Color) = (0,0.5730133,1,1)
		_DepthColor("DepthColor", Color) = (0,0.3348873,0.5849056,1)
		_Opacity("Opacity", Float) = 2
		_FlowSpeed("FlowSpeed", Vector) = (1,0,0,0)
		_Foam("Foam", 2D) = "white" {}
		_FoamSize("FoamSize", Float) = 1
		_FoamOpacity("FoamOpacity", Range( 0 , 1)) = 0.1034122
		_TurbulenceAmount("TurbulenceAmount", Range( 0 , 1)) = 0.02941177
		_TurbulenceSize("TurbulenceSize", Float) = 3
		_TurbulenceSpeed("TurbulenceSpeed", Float) = 10
		_WaveScale("WaveScale", Float) = 4
		_WaveOpacity("WaveOpacity", Float) = 0.6161128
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
		#pragma surface surf Standard alpha:fade keepalpha exclude_path:deferred 
		struct Input
		{
			float2 uv_texcoord;
		};

		uniform sampler2D _Foam;
		uniform float _FoamSize;
		uniform float2 _FlowSpeed;
		uniform float _TurbulenceSpeed;
		uniform float _TurbulenceSize;
		uniform float _TurbulenceAmount;
		uniform float _FoamOpacity;
		uniform float4 _SurfaceColor;
		uniform float4 _DepthColor;
		uniform float _WaveScale;
		uniform float _WaveOpacity;
		uniform float _Opacity;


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


		void surf( Input i , inout SurfaceOutputStandard o )
		{
			float2 temp_cast_0 = (_FoamSize).xx;
			float mulTime119 = _Time.y * 0.1;
			float2 uv_TexCoord118 = i.uv_texcoord * temp_cast_0 + ( mulTime119 * _FlowSpeed );
			float mulTime136 = _Time.y * ( _TurbulenceSpeed / 100.0 );
			float2 uv_TexCoord130 = i.uv_texcoord + ( mulTime136 * _FlowSpeed );
			float simplePerlin2D129 = snoise( uv_TexCoord130*_TurbulenceSize );
			simplePerlin2D129 = simplePerlin2D129*0.5 + 0.5;
			float lerpResult132 = lerp( 1.0 , simplePerlin2D129 , (0.0 + (_TurbulenceAmount - 0.0) * (0.001 - 0.0) / (1.0 - 0.0)));
			float4 temp_cast_1 = ((1.0 + (_FoamOpacity - 0.0) * (0.0 - 1.0) / (1.0 - 0.0))).xxxx;
			float4 clampResult127 = clamp( ( ( 1.0 - tex2D( _Foam, ( uv_TexCoord118 * lerpResult132 ) ) ) - temp_cast_1 ) , float4( 0,0,0,0 ) , float4( 1,1,1,1 ) );
			float2 uv_TexCoord140 = i.uv_texcoord * float2( 1,-1 ) + ( uv_TexCoord118 * float2( 0.1,0.1 ) );
			float simplePerlin2D139 = snoise( uv_TexCoord140*_WaveScale );
			simplePerlin2D139 = simplePerlin2D139*0.5 + 0.5;
			float4 lerpResult28 = lerp( _SurfaceColor , _DepthColor , ( simplePerlin2D139 * _WaveOpacity ));
			o.Emission = ( clampResult127 + lerpResult28 ).rgb;
			o.Alpha = _Opacity;
		}

		ENDCG
	}
	Fallback "Diffuse"
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=19105
Node;AmplifyShaderEditor.OneMinusNode;116;-494.4832,-907.162;Inherit;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;126;-328.6763,-832.9079;Inherit;True;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ClampOpNode;127;-88.88631,-779.8558;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;1,1,1,1;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;125;-822.6763,-660.9079;Inherit;False;Property;_FoamOpacity;FoamOpacity;6;0;Create;True;0;0;0;False;0;False;0.1034122;0.06;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.TFHCRemapNode;128;-531.8862,-670.8558;Inherit;False;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;1;False;4;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;131;-1021.604,-867.229;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.NoiseGeneratorNode;129;-1401.604,-763.2289;Inherit;True;Simplex2D;True;False;2;0;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;134;-1600.313,-597.5057;Inherit;False;Property;_TurbulenceSize;TurbulenceSize;8;0;Create;True;0;0;0;False;0;False;3;15;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;132;-1137.708,-747.3008;Inherit;True;3;0;FLOAT;1;False;1;FLOAT;1;False;2;FLOAT;0.98;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;133;-1637.753,-493.8177;Inherit;False;Property;_TurbulenceAmount;TurbulenceAmount;7;0;Create;True;0;0;0;False;0;False;0.02941177;0.285;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;826.4589,3.658043;Float;False;True;-1;2;ASEMaterialInspector;0;0;Standard;Pinpin/Other/CustomWater;False;False;False;False;False;False;False;False;False;False;False;False;False;False;True;False;False;False;False;False;False;Back;0;False;;0;False;;False;0;False;;0;False;;False;0;Transparent;5;True;False;0;False;Transparent;;Transparent;ForwardOnly;12;all;True;True;True;True;0;False;;False;0;False;;255;False;;255;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;0;False;;False;2;33.3;10;25;False;5;True;2;5;False;;10;False;;0;0;False;;0;False;;0;False;;0;False;;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;-1;-1;-1;-1;0;False;0;0;False;;-1;0;False;;0;0;0;False;0.3;False;;0;False;;False;16;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
Node;AmplifyShaderEditor.NoiseGeneratorNode;139;-818.7631,-231.1632;Inherit;True;Simplex2D;True;False;2;0;FLOAT2;0,0;False;1;FLOAT;5;False;1;FLOAT;0
Node;AmplifyShaderEditor.TFHCRemapNode;135;-1361.753,-488.8177;Inherit;False;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;0;False;4;FLOAT;0.001;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;150;590.418,212.5149;Inherit;False;Property;_Opacity;Opacity;2;0;Create;True;0;0;0;False;0;False;2;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;145;-1390.812,-208.7092;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0.1,0.1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;140;-1187.821,-217.7907;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,-1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;146;-1043.643,-65.0863;Inherit;False;Property;_WaveScale;WaveScale;10;0;Create;True;0;0;0;False;0;False;4;3.95;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;118;-1457.619,-950.6423;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;143;-308.7989,-192.2966;Inherit;True;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;147;-524.4429,-66.28629;Inherit;False;Property;_WaveOpacity;WaveOpacity;11;0;Create;True;0;0;0;False;0;False;0.6161128;0.921;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;28;82.85166,-29.21039;Inherit;False;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;3;-300.4019,-556.3812;Inherit;False;Property;_SurfaceColor;SurfaceColor;0;0;Create;True;0;0;0;False;0;False;0,0.5730133,1,1;0.1673193,0.5289721,0.754717,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;31;-298.5938,-386.078;Inherit;False;Property;_DepthColor;DepthColor;1;0;Create;True;0;0;0;False;0;False;0,0.3348873,0.5849056,1;0.6367924,0.8604202,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;130;-1667.604,-752.2289;Inherit;False;0;-1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleTimeNode;136;-2048.041,-809.6636;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;138;-2221.756,-793.2667;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;100;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;121;-1984.178,-1100.569;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;155;-1850.039,-742.4846;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;137;-2438.472,-838.8696;Inherit;False;Property;_TurbulenceSpeed;TurbulenceSpeed;9;0;Create;True;0;0;0;False;0;False;10;0.2;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;115;-867.4948,-933.8313;Inherit;True;Property;_Foam;Foam;4;0;Create;True;0;0;0;False;0;False;-1;e5978ecbfd7069540bd841f62973d43d;e5978ecbfd7069540bd841f62973d43d;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.Vector2Node;120;-2294.678,-1040.269;Inherit;False;Property;_FlowSpeed;FlowSpeed;3;0;Create;True;0;0;0;False;0;False;1,0;1,0;0;3;FLOAT2;0;FLOAT;1;FLOAT;2
Node;AmplifyShaderEditor.RangedFloatNode;124;-1714.818,-1069.101;Inherit;False;Property;_FoamSize;FoamSize;5;0;Create;True;0;0;0;False;0;False;1;23;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;119;-2285.078,-1138.069;Inherit;False;1;0;FLOAT;0.1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;117;415.4639,-27.12675;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
WireConnection;116;0;115;0
WireConnection;126;0;116;0
WireConnection;126;1;128;0
WireConnection;127;0;126;0
WireConnection;128;0;125;0
WireConnection;131;0;118;0
WireConnection;131;1;132;0
WireConnection;129;0;130;0
WireConnection;129;1;134;0
WireConnection;132;1;129;0
WireConnection;132;2;135;0
WireConnection;0;2;117;0
WireConnection;0;9;150;0
WireConnection;139;0;140;0
WireConnection;139;1;146;0
WireConnection;135;0;133;0
WireConnection;145;0;118;0
WireConnection;140;1;145;0
WireConnection;118;0;124;0
WireConnection;118;1;121;0
WireConnection;143;0;139;0
WireConnection;143;1;147;0
WireConnection;28;0;3;0
WireConnection;28;1;31;0
WireConnection;28;2;143;0
WireConnection;130;1;155;0
WireConnection;136;0;138;0
WireConnection;138;0;137;0
WireConnection;121;0;119;0
WireConnection;121;1;120;0
WireConnection;155;0;136;0
WireConnection;155;1;120;0
WireConnection;115;1;131;0
WireConnection;117;0;127;0
WireConnection;117;1;28;0
ASEEND*/
//CHKSM=2AD6FA1AFB0B8E681ADBA71ECBE9CE792B572D26