using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class AnimationActiveTrigger : MonoBehaviour
{
    public void ActiveSelf()
    {
        gameObject.SetActive(false);
    }
}
