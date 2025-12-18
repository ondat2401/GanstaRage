using UnityEngine;
using System.Collections;

public class CameraShake : MonoBehaviour
{
    private Vector3 originalPos;

    public void Shake(float duration, float magnitude)
    {
        StopAllCoroutines();
        StartCoroutine(ShakeCoroutine(duration, magnitude));
    }

    private IEnumerator ShakeCoroutine(float duration, float magnitude)
    {
        originalPos = transform.localPosition;
        float elapsed = 0f;

        while (elapsed < duration)
        {
            float x = Random.Range(-1f, 1f) * magnitude;
            float y = Random.Range(-1f, 1f) * magnitude;

            transform.localPosition = originalPos + new Vector3(x, y, 0);

            elapsed += Time.deltaTime;
            yield return null;
        }

        transform.localPosition = originalPos;
    }
    private void OnShake(CameraShakeData evt)
    {
        Shake(evt.duration, evt.magnitude);
    }
    void OnEnable()
    {
        EventBus.Subscribe<CameraShakeData>(OnShake);
    }
    void OnDisable()
    {
        EventBus.Unsubscribe<CameraShakeData>(OnShake);
    }


}
public class CameraShakeData
{
    public float duration;
    public float magnitude;
}