package vk;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f24574a = Uri.parse("content://com.samsung.app.honeyspace.edge.history.cocktailprovider/handler_size_history");

    public b() {
        super((g.a) null);
    }

    @Override // g.b
    public final Uri f() {
        return f24574a;
    }

    @Override // g.b
    public final int h() {
        return 20;
    }

    @Override // g.b
    public final String j() {
        return "handler_size_history";
    }

    @Override // g.b
    public final String k() {
        return "updateHandlerSizeHistory";
    }
}
