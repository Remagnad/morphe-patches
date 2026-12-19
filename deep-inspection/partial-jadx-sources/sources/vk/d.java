package vk;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f24578a = Uri.parse("content://com.samsung.app.honeyspace.edge.history.cocktailprovider/ontrimmemory_history");

    public d() {
        super((g.a) null);
    }

    @Override // g.b
    public final Uri f() {
        return f24578a;
    }

    @Override // g.b
    public final int h() {
        return 10;
    }

    @Override // g.b
    public final String j() {
        return "ontrimmemory_history";
    }

    @Override // g.b
    public final String k() {
        return "updateOnTrimMemoryHistory";
    }
}
