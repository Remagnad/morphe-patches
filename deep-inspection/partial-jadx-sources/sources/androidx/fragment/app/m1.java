package androidx.fragment.app;

import android.transition.Transition;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class m1 implements Transition.TransitionListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f2166a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f2167b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f2168c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ArrayList f2169d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f2170e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ ArrayList f2171f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ o1 f2172g;

    public m1(o1 o1Var, Object obj, ArrayList arrayList, Object obj2, ArrayList arrayList2) {
        this.f2172g = o1Var;
        this.f2166a = obj;
        this.f2167b = arrayList;
        this.f2170e = obj2;
        this.f2171f = arrayList2;
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionCancel(Transition transition) {
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionEnd(Transition transition) {
        transition.removeListener(this);
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionPause(Transition transition) {
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionResume(Transition transition) {
    }

    @Override // android.transition.Transition.TransitionListener
    public final void onTransitionStart(Transition transition) {
        o1 o1Var = this.f2172g;
        Object obj = this.f2166a;
        if (obj != null) {
            o1Var.t(obj, this.f2167b, null);
        }
        Object obj2 = this.f2168c;
        if (obj2 != null) {
            o1Var.t(obj2, this.f2169d, null);
        }
        Object obj3 = this.f2170e;
        if (obj3 != null) {
            o1Var.t(obj3, this.f2171f, null);
        }
    }
}
