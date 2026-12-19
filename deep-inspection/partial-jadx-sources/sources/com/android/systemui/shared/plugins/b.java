package com.android.systemui.shared.plugins;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4888e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PluginActionManager f4889h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f4890i;

    public /* synthetic */ b(PluginActionManager pluginActionManager, String str, int i6) {
        this.f4888e = i6;
        this.f4889h = pluginActionManager;
        this.f4890i = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f4888e;
        String str = this.f4890i;
        PluginActionManager pluginActionManager = this.f4889h;
        switch (i6) {
            case 0:
                pluginActionManager.lambda$reloadPackage$3(str);
                break;
            default:
                pluginActionManager.lambda$onPackageRemoved$2(str);
                break;
        }
    }
}
