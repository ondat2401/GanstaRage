using UnityEngine;

public interface IPoolable
{
    void OnSpawn();   // Called when object taken from pool
    void OnDespawn(); // Called when object returned
}
