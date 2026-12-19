package androidx.fragment.app;

import android.transition.Transition;

/* JADX INFO: loaded from: classes.dex */
public final class l extends k {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f2157c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f2158d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f2159e;

    public l(u1 u1Var, u0.d dVar, boolean z2, boolean z3) {
        super(u1Var, dVar);
        int i6 = u1Var.f2208a;
        Fragment fragment = u1Var.f2210c;
        if (i6 == 2) {
            this.f2157c = z2 ? fragment.getReenterTransition() : fragment.getEnterTransition();
            this.f2158d = z2 ? fragment.getAllowReturnTransitionOverlap() : fragment.getAllowEnterTransitionOverlap();
        } else {
            this.f2157c = z2 ? fragment.getReturnTransition() : fragment.getExitTransition();
            this.f2158d = true;
        }
        if (!z3) {
            this.f2159e = null;
        } else if (z2) {
            this.f2159e = fragment.getSharedElementReturnTransition();
        } else {
            this.f2159e = fragment.getSharedElementEnterTransition();
        }
    }

    public final q1 c(Object obj) {
        if (obj == null) {
            return null;
        }
        o1 o1Var = j1.f2150a;
        if (obj instanceof Transition) {
            return o1Var;
        }
        q1 q1Var = j1.f2151b;
        if (q1Var != null && q1Var.e(obj)) {
            return q1Var;
        }
        throw new IllegalArgumentException("Transition " + obj + " for fragment " + this.f2152a.f2210c + " is not a valid framework Transition or AndroidX Transition");
    }
}
