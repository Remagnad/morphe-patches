package ff;

import android.content.Context;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f11209a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11210b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f11211c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j f11212d;

    public b(Context context, int i6, int i10) {
        k.m(context, "context");
        this.f11209a = context;
        this.f11210b = i6;
        this.f11211c = i10;
        this.f11212d = k.G(new hc.c(29, this));
    }

    public final int a(int i6, int i10) {
        return (int) this.f11209a.getResources().getFraction(i6, i10, 1);
    }

    public final int b(int i6) {
        return (int) this.f11209a.getResources().getDimension(i6);
    }
}
