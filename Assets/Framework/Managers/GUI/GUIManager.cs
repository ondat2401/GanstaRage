using System.Collections.Generic;
using UnityEngine;

public class GUIManager : SingletonMonoDontDestroy<GUIManager>
{
    [SerializeField] private List<GUIBase> guis = new();
    private Dictionary<string, GUIBase> guiDict = new();
    private readonly List<(int priority, string guiName, GUIBase.Data data)> showQueue = new();
    private bool isShowing = false;

    protected override void Awake()
    {
        base.Awake();

        guiDict.Clear();
        foreach (var gui in guis)
        {
            if (gui == null) continue;
            gui.GUIName = gui.GetType().Name; //catch guis name
            guiDict[gui.GUIName] = gui;
            //gui.gameObject.SetActive(false); // hide all guis
        }
    }
    /// <summary>
    /// Show GUI
    /// </summary>
    public void ShowGUI<T>(string guiName, T data = null) where T : GUIBase.Data, new()
    {
        if (guiDict.TryGetValue(guiName, out var gui))
        {
            // Auto create new data if not provided
            if (data == null)
                data = new T();

            gui.gameObject.ActiveTrue(() =>
            {
                gui.OnShow(data);
                EventBus.Publish(data);
            });
        }
        else
        {
            Debug.LogWarning($"GUI {guiName} not found!");
        }
    }

    /// <summary>
    /// Enqueue show GUI
    /// </summary>
    public void EnqueueShow<T>(string guiName, T data = null, int priority = 0) where T : GUIBase.Data
    {
        showQueue.Add((priority, guiName, data));
        showQueue.Sort((a, b) => b.priority.CompareTo(a.priority)); // sort by priority

        if (!isShowing) ProcessNext();
    }

    private void ProcessNext()
    {
        if (showQueue.Count == 0)
        {
            isShowing = false;
            return;
        }

        isShowing = true;
        var (priority, guiName, data) = showQueue[0];
        showQueue.RemoveAt(0);

        ShowGUI(guiName, data);
    }
    /// <summary>
    /// Close GUI
    /// </summary>
    public void Close(string guiName)
    {
        if (guiDict.TryGetValue(guiName, out var gui))
        {
            gui.OnClose();
            gui.gameObject.ActiveFalse();
            ProcessNext();
        }
    }

    public void CloseAll()
    {
        foreach (var gui in guiDict.Values)
        {
            gui.OnClose();
        }
        showQueue.Clear();
        isShowing = false;
    }
    void Start()
    {
        //GUIManager.Instance.ShowGUI(GUIName.MainMenu, new GUIBase.Data());
    }
}