package l3;

import android.content.Context;
import f3.i0;
import g1.y;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes.dex */
public final class g implements k3.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16703e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f16704h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final i0 f16705i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f16706j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f16707k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f16708l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f16709m;

    public g(Context context, String str, i0 i0Var, boolean z2, boolean z3) {
        k.m(context, "context");
        k.m(i0Var, "callback");
        this.f16703e = context;
        this.f16704h = str;
        this.f16705i = i0Var;
        this.f16706j = z2;
        this.f16707k = z3;
        this.f16708l = k.G(new y(5, this));
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        if (this.f16708l.f17974h != qh.a.f20939k) {
            ((f) this.f16708l.getValue()).close();
        }
    }

    @Override // k3.f
    public final k3.b getReadableDatabase() {
        return ((f) this.f16708l.getValue()).N(false);
    }

    @Override // k3.f
    public final k3.b getWritableDatabase() {
        return ((f) this.f16708l.getValue()).N(true);
    }

    @Override // k3.f
    public final void setWriteAheadLoggingEnabled(boolean z2) {
        if (this.f16708l.f17974h != qh.a.f20939k) {
            f fVar = (f) this.f16708l.getValue();
            k.m(fVar, "sQLiteOpenHelper");
            fVar.setWriteAheadLoggingEnabled(z2);
        }
        this.f16709m = z2;
    }
}
