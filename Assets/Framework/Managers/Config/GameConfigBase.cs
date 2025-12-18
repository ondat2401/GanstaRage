using UnityEngine;

public abstract class GameConfigBase : ScriptableObject
{
    public virtual string ConfigName => GetType().Name;
}
