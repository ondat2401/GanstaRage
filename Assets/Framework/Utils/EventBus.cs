using System;
using System.Collections.Generic;

public static class EventBus
{
    // key = type of event, value = delegate
    private static readonly Dictionary<Type, Delegate> _subscribers = new Dictionary<Type, Delegate>();

    // Subscribe
    public static void Subscribe<T>(Action<T> callback)
    {
        if (_subscribers.TryGetValue(typeof(T), out var del))
            _subscribers[typeof(T)] = (Action<T>)del + callback;
        else
            _subscribers[typeof(T)] = callback;
    }

    // Unsubscribe
    public static void Unsubscribe<T>(Action<T> callback)
    {
        if (_subscribers.TryGetValue(typeof(T), out var del))
        {
            var newDel = (Action<T>)del - callback;
            if (newDel == null)
                _subscribers.Remove(typeof(T));
            else
                _subscribers[typeof(T)] = newDel;
        }
    }

    // Publish
    public static void Publish<T>(T evt)
    {
        if (_subscribers.TryGetValue(typeof(T), out var del))
            ((Action<T>)del)?.Invoke(evt);
    }
}
// // 1. Định nghĩa event
// public struct LevelUpEvent
// {
//     public int Level;
// }

// // 2. Subscribe
// void OnEnable()
// {
//     EventBus.Subscribe<LevelUpEvent>(OnLevelUp);
// }

// void OnDisable()
// {
//     EventBus.Unsubscribe<LevelUpEvent>(OnLevelUp);
// }

// void OnLevelUp(LevelUpEvent evt)
// {
//     UnityEngine.Debug.Log("Level up! " + evt.Level);
// }

// // 3. Publish
// void Update()
// {
//     if (UnityEngine.Input.GetKeyDown(UnityEngine.KeyCode.Space))
//         EventBus.Publish(new LevelUpEvent { Level = 2 });
// }
