package com.android.systemui.shared.plugins;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4885e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PluginActionManager f4886h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PluginInstance f4887i;

    public /* synthetic */ a(PluginActionManager pluginActionManager, PluginInstance pluginInstance, int i6) {
        this.f4885e = i6;
        this.f4886h = pluginActionManager;
        this.f4887i = pluginInstance;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f4885e;
        PluginInstance pluginInstance = this.f4887i;
        PluginActionManager pluginActionManager = this.f4886h;
        switch (i6) {
            case 0:
                pluginActionManager.lambda$destroy$1(pluginInstance);
                break;
            case 1:
                pluginActionManager.lambda$queryAll$4(pluginInstance);
                break;
            case 2:
                pluginActionManager.lambda$removePkg$5(pluginInstance);
                break;
            default:
                pluginActionManager.lambda$handleQueryPlugins$6(pluginInstance);
                break;
        }
    }
}
