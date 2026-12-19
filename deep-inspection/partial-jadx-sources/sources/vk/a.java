package vk;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f24573a = Uri.parse("content://com.samsung.app.honeyspace.edge.history.cocktailprovider/cocktail_history");

    public a() {
        super((g.a) null);
    }

    @Override // g.b
    public final Uri f() {
        return f24573a;
    }

    @Override // g.b
    public final int h() {
        return 50;
    }

    @Override // g.b
    public final String j() {
        return "cocktail_history";
    }

    @Override // g.b
    public final String k() {
        return "updateCocktailHistory";
    }
}
