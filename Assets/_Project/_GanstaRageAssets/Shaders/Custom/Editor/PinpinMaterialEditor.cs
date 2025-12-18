using System.Collections.Generic;
using UnityEngine;
using UnityEditor;
using System.Linq;
using System.Text.RegularExpressions;

public class PinpinMaterialEditor : MaterialEditor
{
	private const string showIfAttribute = "ShowIf";
	private const string showOnlyIfAttribute = "ShowOnlyIf";

	public override void OnInspectorGUI ()
	{
		if (!isVisible)
			return;

		Material targetMat = target as Material;
		string[] shaderKeywords = targetMat.shaderKeywords;


		serializedObject.Update();
		var theShader = serializedObject.FindProperty("m_Shader");
		if (isVisible && !theShader.hasMultipleDifferentValues && theShader.objectReferenceValue != null)
		{
			EditorGUI.BeginChangeCheck();
			float controlSize = 64;
			
			EditorGUIUtility.fieldWidth = controlSize;
			Shader shader = theShader.objectReferenceValue as Shader;

			EditorGUI.BeginChangeCheck();
			MaterialProperty[] properties = GetMaterialProperties(targets);
			for (int i = 0; i < properties.Length; i++)
			{
				//EditorGUIUtility.labelWidth = Screen.width - controlSize * 2;
				MaterialProperty p = properties[i];
				string[] attributes = shader.GetPropertyAttributes(i);
				string showIfParameter = string.Empty;
				string showOnlyIfParameter = string.Empty;

				foreach (string a in attributes)
				{
					if (Regex.IsMatch(a, showIfAttribute, RegexOptions.IgnoreCase))
					{
						showIfParameter = Regex.Replace(a, "[()]", "");
						showIfParameter = showIfParameter.Substring(showIfAttribute.Length);
					}
					if(Regex.IsMatch(a, showOnlyIfAttribute, RegexOptions.IgnoreCase))
					{
						showOnlyIfParameter = Regex.Replace(a, "[()]", "");
						showOnlyIfParameter = showOnlyIfParameter.Substring(showOnlyIfAttribute.Length);
					}
					if(Regex.IsMatch(a, "Enum", RegexOptions.IgnoreCase))
					{
						//EditorGUIUtility.labelWidth = (int)(Screen.width / 2f);
					}
				}
				
				ShaderPropertyImpl(p, showIfParameter, showOnlyIfParameter, shaderKeywords);
			}

			EnableInstancingField();

			if (EditorGUI.EndChangeCheck())
			{
				PropertiesChanged();
			}
		}
	}

	private void ShaderPropertyImpl ( MaterialProperty property, string showIfParameter, string showOnlyIfParameter, string[] shaderKeyWords )
	{
		if (string.IsNullOrEmpty(property.displayName))
			return;

		if (!string.IsNullOrEmpty(showOnlyIfParameter))
		{
			bool match = false;

			foreach (string keyWord in shaderKeyWords)
			{
				if (Regex.IsMatch(keyWord, showOnlyIfParameter, RegexOptions.IgnoreCase))
				{
					match = true;
				}
			}

			if (!match)
				return;
		}

		if (!string.IsNullOrEmpty(showIfParameter))
		{
			bool match = false;

			string[] splitParameter = showIfParameter.Split(',');
			foreach(string p in splitParameter)
			{
				foreach (string keyWord in shaderKeyWords)
				{
					if (Regex.IsMatch(keyWord, p.Trim(), RegexOptions.IgnoreCase))
					{
						match = true;
					}
				}
			}

			if (!match)
				return;
		}

		// If we've gotten to this point, draw the shader property regulairly.

		//Rect position = EditorGUILayout.GetControlRect(true, GetDefaultPropertyHeight(property), EditorStyles.layerMaskField);
		//DefaultShaderProperty(position, property, property.displayName);

		ShaderProperty(property, property.displayName);
	}
}
