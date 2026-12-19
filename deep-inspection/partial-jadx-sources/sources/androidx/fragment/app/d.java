package androidx.fragment.app;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class d extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f2064e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f2065h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f2066i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ u1 f2067j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ j f2068k;

    public d(ViewGroup viewGroup, View view, boolean z2, u1 u1Var, j jVar) {
        this.f2064e = viewGroup;
        this.f2065h = view;
        this.f2066i = z2;
        this.f2067j = u1Var;
        this.f2068k = jVar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        ViewGroup viewGroup = this.f2064e;
        View view = this.f2065h;
        viewGroup.endViewTransition(view);
        boolean z2 = this.f2066i;
        u1 u1Var = this.f2067j;
        if (z2) {
            android.support.v4.media.e.a(u1Var.f2208a, view);
        }
        this.f2068k.a();
        if (x0.I(2)) {
            Log.v("FragmentManager", "Animator from operation " + u1Var + " has ended.");
        }
    }
}
