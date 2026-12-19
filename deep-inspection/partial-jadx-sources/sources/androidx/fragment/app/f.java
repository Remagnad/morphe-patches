package androidx.fragment.app;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Animation.AnimationListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ u1 f2087a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f2088b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ View f2089c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ j f2090d;

    public f(u1 u1Var, ViewGroup viewGroup, View view, j jVar) {
        this.f2087a = u1Var;
        this.f2088b = viewGroup;
        this.f2089c = view;
        this.f2090d = jVar;
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationEnd(Animation animation) {
        this.f2088b.post(new e(0, this));
        if (x0.I(2)) {
            Log.v("FragmentManager", "Animation from operation " + this.f2087a + " has ended.");
        }
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationRepeat(Animation animation) {
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationStart(Animation animation) {
        if (x0.I(2)) {
            Log.v("FragmentManager", "Animation from operation " + this.f2087a + " has reached onAnimationStart.");
        }
    }
}
