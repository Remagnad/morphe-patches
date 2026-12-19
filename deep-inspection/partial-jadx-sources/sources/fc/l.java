package fc;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public abstract class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10995a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f10996b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10997c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f10998d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f10999e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f11000f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f11001g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f11002h;

    public l(Context context, WindowBounds windowBounds) {
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f10995a = context;
        this.f10996b = android.support.v4.media.e.i(context) == 1;
        this.f10997c = windowBounds.getInsetsIgnoreCutout().left;
        this.f10998d = windowBounds.getInsetsIgnoreCutout().right;
        this.f10999e = gi.k.G(new j(windowBounds, this));
        this.f11000f = gi.k.G(new j(this, windowBounds));
        this.f11001g = gi.k.G(new k(this, 0));
        this.f11002h = gi.k.G(new k(this, 1));
    }

    public abstract int a();

    public abstract MutableStateFlow b();

    public abstract MutableStateFlow c();

    public abstract MutableStateFlow d();

    public abstract MutableStateFlow e();

    public final int f(int i6, int i10) {
        return (int) this.f10995a.getResources().getFraction(i6, i10, 1);
    }

    public abstract int g();

    public abstract int h();

    public void i(int i6) {
    }
}
