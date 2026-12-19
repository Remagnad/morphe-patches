package androidx.fragment.app;

import android.util.Log;
import android.view.View;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2208a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2209b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Fragment f2210c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f2211d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashSet f2212e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f2213f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2214g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final f1 f2215h;

    public u1(int i6, int i10, f1 f1Var, u0.d dVar) {
        Fragment fragment = f1Var.f2098c;
        this.f2211d = new ArrayList();
        this.f2212e = new HashSet();
        this.f2213f = false;
        this.f2214g = false;
        this.f2208a = i6;
        this.f2209b = i10;
        this.f2210c = fragment;
        dVar.b(new n0(4, this));
        this.f2215h = f1Var;
    }

    public final void a() {
        if (this.f2213f) {
            return;
        }
        this.f2213f = true;
        HashSet hashSet = this.f2212e;
        if (hashSet.isEmpty()) {
            b();
            return;
        }
        Iterator it = new ArrayList(hashSet).iterator();
        while (it.hasNext()) {
            ((u0.d) it.next()).a();
        }
    }

    public final void b() {
        if (!this.f2214g) {
            if (x0.I(2)) {
                Log.v("FragmentManager", "SpecialEffectsController: " + this + " has called complete.");
            }
            this.f2214g = true;
            Iterator it = this.f2211d.iterator();
            while (it.hasNext()) {
                ((Runnable) it.next()).run();
            }
        }
        this.f2215h.j();
    }

    public final void c(int i6, int i10) {
        if (i10 == 0) {
            throw null;
        }
        int i11 = i10 - 1;
        Fragment fragment = this.f2210c;
        if (i11 == 0) {
            if (this.f2208a != 1) {
                if (x0.I(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: For fragment " + fragment + " mFinalState = " + android.support.v4.media.e.C(this.f2208a) + " -> " + android.support.v4.media.e.C(i6) + ". ");
                }
                this.f2208a = i6;
                return;
            }
            return;
        }
        if (i11 == 1) {
            if (this.f2208a == 1) {
                if (x0.I(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: For fragment " + fragment + " mFinalState = REMOVED -> VISIBLE. mLifecycleImpact = " + android.support.v4.media.e.B(this.f2209b) + " to ADDING.");
                }
                this.f2208a = 2;
                this.f2209b = 2;
                return;
            }
            return;
        }
        if (i11 != 2) {
            return;
        }
        if (x0.I(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: For fragment " + fragment + " mFinalState = " + android.support.v4.media.e.C(this.f2208a) + " -> REMOVED. mLifecycleImpact  = " + android.support.v4.media.e.B(this.f2209b) + " to REMOVING.");
        }
        this.f2208a = 1;
        this.f2209b = 3;
    }

    public final void d() {
        int i6 = this.f2209b;
        f1 f1Var = this.f2215h;
        if (i6 != 2) {
            if (i6 == 3) {
                Fragment fragment = f1Var.f2098c;
                View viewRequireView = fragment.requireView();
                if (x0.I(2)) {
                    Log.v("FragmentManager", "Clearing focus " + viewRequireView.findFocus() + " on view " + viewRequireView + " for Fragment " + fragment);
                }
                viewRequireView.clearFocus();
                return;
            }
            return;
        }
        Fragment fragment2 = f1Var.f2098c;
        View viewFindFocus = fragment2.mView.findFocus();
        if (viewFindFocus != null) {
            fragment2.setFocusedView(viewFindFocus);
            if (x0.I(2)) {
                Log.v("FragmentManager", "requestFocus: Saved focused view " + viewFindFocus + " for Fragment " + fragment2);
            }
        }
        View viewRequireView2 = this.f2210c.requireView();
        if (viewRequireView2.getParent() == null) {
            f1Var.a();
            viewRequireView2.setAlpha(0.0f);
        }
        if (viewRequireView2.getAlpha() == 0.0f && viewRequireView2.getVisibility() == 0) {
            viewRequireView2.setVisibility(4);
        }
        viewRequireView2.setAlpha(fragment2.getPostOnViewCreatedAlpha());
    }

    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public final String toString() {
        return "Operation {" + Integer.toHexString(System.identityHashCode(this)) + "} {mFinalState = " + android.support.v4.media.e.C(this.f2208a) + "} {mLifecycleImpact = " + android.support.v4.media.e.B(this.f2209b) + "} {mFragment = " + this.f2210c + "}";
    }
}
