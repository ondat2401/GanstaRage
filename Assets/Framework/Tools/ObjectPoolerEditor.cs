using UnityEditor;
using UnityEngine;

[CustomEditor(typeof(ObjectPooler))]
public class ObjectPoolerEditor : Editor
{
    public override void OnInspectorGUI()
    {
        DrawDefaultInspector();

        ObjectPooler pooler = (ObjectPooler)target;

        GUILayout.Space(10);
        EditorGUILayout.LabelField("Pool Manager", EditorStyles.boldLabel);

        if (Application.isPlaying)
        {
            if (GUILayout.Button("Preload All"))
            {
                foreach (var setting in pooler.poolPrefabs)
                {
                    if (setting.prefab != null)
                        pooler.Preload(setting.prefab, setting.preloadCount, setting.maxSize);
                }
            }
        }
        else
        {
            EditorGUILayout.HelpBox("Preload will be available only in play mode!", MessageType.Info);
        }
    }
}
