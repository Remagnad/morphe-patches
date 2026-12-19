package hj;

import android.content.Context;
import android.graphics.drawable.Drawable;
import com.honeyspace.common.log.LogTag;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements x0.h, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f13679e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f13680h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f13681i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f13682j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f13683k;

    public a(Context context, int i6, boolean z2) {
        gi.k.m(context, "context");
        this.f13679e = context;
        this.f13680h = i6;
        this.f13681i = z2;
        this.f13682j = "AppsEdge.EmptyIconSupplier";
        this.f13683k = gi.k.G(new gf.a(13, this));
    }

    @Override // x0.h
    public final Object get() {
        return (Drawable) this.f13683k.getValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13682j;
    }
}
