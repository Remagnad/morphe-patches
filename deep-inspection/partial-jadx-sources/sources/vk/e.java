package vk;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f24579a = Uri.parse("content://com.samsung.app.honeyspace.edge.history.cocktailprovider/panel_history");

    public e() {
        super((g.a) null);
    }

    @Override // g.b
    public final Uri f() {
        return f24579a;
    }

    @Override // g.b
    public final int h() {
        return 50;
    }

    @Override // g.b
    public final String j() {
        return "panel_history";
    }

    @Override // g.b
    public final String k() {
        return "updatePanelHistory";
    }
}
