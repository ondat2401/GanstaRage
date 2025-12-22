using System.Collections.Generic;
using DG.Tweening;
using UnityEngine;

public class MoveTweenRunner : MonoBehaviour
{
    [SerializeField] private List<MoveTweenData> tweenDatas;

    private Sequence _sequence;
    private Vector3 _startLocalPos;
    private Vector3 _startLocalScale;
    private Quaternion _startLocalRot;

    private void Awake()
    {
        _startLocalPos = transform.localPosition;
        _startLocalScale = transform.localScale;
        _startLocalRot = transform.localRotation;
    }

    private void OnEnable()
    {
        Play();
    }

    public void Play()
    {
        if (tweenDatas == null || tweenDatas.Count == 0) return;

        _sequence?.Kill();
        _sequence = DOTween.Sequence();

        Vector3 currentPos = _startLocalPos;
        Vector3 currentScale = _startLocalScale;
        Quaternion currentRot = _startLocalRot;

        foreach (var data in tweenDatas)
        {
            var step = DOTween.Sequence();

            if (data.enableMove)
            {
                currentPos += data.moveOffset;
                step.Join(transform.DOLocalMove(currentPos, data.duration));
            }

            if (data.enableRotate)
            {
                currentRot *= Quaternion.Euler(data.rotateOffset);
                step.Join(transform.DOLocalRotateQuaternion(currentRot, data.duration));
            }

            if (data.enableScale)
            {
                currentScale += data.scaleOffset;
                step.Join(transform.DOScale(currentScale, data.duration));
            }

            step.SetEase(data.ease);
            _sequence.Append(step);
        }
    }

    public void Stop(bool reset = false)
    {
        _sequence?.Kill();

        if (!reset) return;

        transform.localPosition = _startLocalPos;
        transform.localScale = _startLocalScale;
        transform.localRotation = _startLocalRot;
    }
}

[System.Serializable]
public class MoveTweenData
{
    public float duration = 0.3f;
    public Ease ease = Ease.OutQuad;

    public bool enableMove;
    public Vector3 moveOffset;

    public bool enableRotate;
    public Vector3 rotateOffset;

    public bool enableScale;
    public Vector3 scaleOffset;
}
