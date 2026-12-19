package lf;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f16892a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f16893b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f16894c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final mm.j f16895d;

    public b(Context context, WindowBounds windowBounds) {
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f16892a = context;
        this.f16893b = windowBounds.getBaseScreenSize().x;
        this.f16894c = windowBounds.getBaseScreenSize().y;
        this.f16895d = gi.k.G(new gf.a(3, this));
    }

    public int a() {
        return 0;
    }

    public int b() {
        return 0;
    }

    public abstract int c();

    public int d() {
        return 0;
    }

    public final int e() {
        return ((Number) this.f16895d.getValue()).intValue();
    }

    public int f() {
        return 0;
    }

    public final int g(int i6, int i10) {
        return (int) this.f16892a.getResources().getFraction(i6, i10, 1);
    }
}
