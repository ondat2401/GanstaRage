using UnityEngine;

public abstract class GUIBase : MonoBehaviour
{
    [HideInInspector] public string GUIName;
    public class Data { }

    public virtual void OnShow(Data data = null)
    {
        //
    }
    public virtual void OnClose()
    {
        //
    }
}
