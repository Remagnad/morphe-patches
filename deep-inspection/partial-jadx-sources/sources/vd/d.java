package vd;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import w0.h;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d extends h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WindowBounds f24514i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final MutableStateFlow f24515j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f24516k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f24517l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f24518m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f24519n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f24520o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f24521p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f24522q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f24523r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableStateFlow f24524s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f24525t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, WindowBounds windowBounds) {
        super(context);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        this.f24514i = windowBounds;
        this.f24515j = StateFlowKt.MutableStateFlow(-1);
        this.f24516k = e(R.fraction.floating_taskbar_app_icon_size_fold, windowBounds.getWidth());
        this.f24517l = e(R.fraction.floating_taskbar_app_icon_size_max_fold, windowBounds.getWidth());
        this.f24518m = e(R.fraction.floating_taskbar_app_icon_size_min_fold, windowBounds.getWidth());
        this.f24519n = e(R.fraction.floating_taskbar_app_icon_size_ratio_fold, windowBounds.getWidth());
        this.f24520o = e(R.fraction.floating_taskbar_app_icon_padding_fold, windowBounds.getWidth());
        this.f24521p = e(R.fraction.floating_taskbar_app_icon_padding_fold_small_count, windowBounds.getWidth());
        this.f24522q = e(R.fraction.floating_taskbar_carrier_height_min_by_height_fold, windowBounds.getHeight());
        this.f24523r = e(R.fraction.floating_taskbar_carrier_width_max_by_width_fold, windowBounds.getWidth());
        this.f24524s = StateFlowKt.MutableStateFlow(-1);
        this.f24525t = d(R.dimen.taskbar_tips_margin_bottom);
    }

    public abstract int A();

    public abstract MutableStateFlow B();

    public abstract int C();

    public abstract int D();

    public abstract int E();

    public abstract int F();

    public abstract MutableStateFlow G();

    public abstract MutableStateFlow H();

    public abstract int I();

    public abstract int J();

    public abstract int K();

    public abstract int L();

    public abstract MutableStateFlow M();

    public abstract MutableStateFlow N();

    public abstract int O();

    public abstract int P();

    public abstract MutableStateFlow Q();

    public abstract MutableStateFlow R();

    public abstract MutableStateFlow S();

    public abstract MutableStateFlow T();

    public final int U() {
        return this.f24514i.getWidth();
    }

    public abstract void V(int i6, boolean z2, boolean z3, boolean z9, int i10, boolean z10, boolean z11);

    public abstract void W(boolean z2, boolean z3, boolean z9, boolean z10);

    public void X(int i6) {
    }

    public abstract void Y();

    public abstract MutableStateFlow n();

    public abstract MutableStateFlow p();

    public abstract MutableStateFlow s();

    public abstract MutableStateFlow t();

    public abstract MutableStateFlow u();

    public MutableStateFlow v() {
        return this.f24524s;
    }

    public abstract int w();

    public abstract int x();

    public final int y() {
        return this.f24514i.getHeight();
    }

    public abstract int z();
}
