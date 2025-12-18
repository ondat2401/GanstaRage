using UnityEngine;

public abstract class PoolingObject : MonoBehaviour, IPoolable
{
    public string ObjectNameKey => OriginPrefab != null ? OriginPrefab.name : name;
    [HideInInspector] public GameObject OriginPrefab;

    public virtual void OnSpawn() { }
    public virtual void OnDespawn() { }

    public void ReturnToPool()
    {
        ObjectPooler.Instance.Return(this);
    }
}
