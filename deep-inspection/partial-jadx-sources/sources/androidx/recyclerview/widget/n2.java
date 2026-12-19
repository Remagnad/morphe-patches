package androidx.recyclerview.widget;

import android.util.Log;
import android.view.animation.Interpolator;

/* JADX INFO: loaded from: classes.dex */
public final class n2 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3332d = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f3334f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f3335g = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3329a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3330b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3331c = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Interpolator f3333e = null;

    public final void a(RecyclerView recyclerView) {
        int i6 = this.f3332d;
        if (i6 >= 0) {
            this.f3332d = -1;
            recyclerView.jumpToPositionForSmoothScroller(i6);
            this.f3334f = false;
            return;
        }
        if (!this.f3334f) {
            this.f3335g = 0;
            return;
        }
        Interpolator interpolator = this.f3333e;
        if (interpolator != null && this.f3331c < 1) {
            throw new IllegalStateException("If you provide an interpolator, you must set a positive duration");
        }
        int i10 = this.f3331c;
        if (i10 < 1) {
            throw new IllegalStateException("Scroll duration must be a positive number");
        }
        recyclerView.mViewFlinger.c(this.f3329a, this.f3330b, interpolator, i10);
        int i11 = this.f3335g + 1;
        this.f3335g = i11;
        if (i11 > 10) {
            Log.e("SeslRecyclerView", "Smooth Scroll action is being updated too frequently. Make sure you are not changing it unless necessary");
        }
        this.f3334f = false;
    }
}
