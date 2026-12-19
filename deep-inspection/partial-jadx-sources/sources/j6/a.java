package j6;

import android.view.View;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class a extends tm.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ BottomSheetBehavior f14858s;

    public a(BottomSheetBehavior bottomSheetBehavior) {
        this.f14858s = bottomSheetBehavior;
    }

    @Override // tm.a
    public final int Q() {
        BottomSheetBehavior bottomSheetBehavior = this.f14858s;
        return bottomSheetBehavior.G ? bottomSheetBehavior.R : bottomSheetBehavior.E;
    }

    @Override // tm.a
    public final void f0(int i6) {
        if (i6 == 1) {
            BottomSheetBehavior bottomSheetBehavior = this.f14858s;
            if (bottomSheetBehavior.I) {
                bottomSheetBehavior.E(1);
            }
        }
    }

    @Override // tm.a
    public final void g0(View view, int i6, int i10, int i11) {
        this.f14858s.v(i10);
    }

    /* JADX WARN: Code duplicated, block: B:50:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:53:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:54:0x00d6  */
    @Override // tm.a
    public final void h0(View view, float f10, float f11) {
        int i6;
        BottomSheetBehavior bottomSheetBehavior = this.f14858s;
        if (f11 < 0.0f) {
            if (!bottomSheetBehavior.f5031b) {
                int top = view.getTop();
                System.currentTimeMillis();
                if (top > bottomSheetBehavior.C) {
                    i6 = 6;
                }
            }
            i6 = 3;
        } else if (bottomSheetBehavior.G && bottomSheetBehavior.F(view, f11)) {
            if (Math.abs(f10) >= Math.abs(f11) || f11 <= 500.0f) {
                if (!(view.getTop() > (bottomSheetBehavior.z() + bottomSheetBehavior.R) / 2)) {
                    if (!bottomSheetBehavior.f5031b && Math.abs(view.getTop() - bottomSheetBehavior.z()) >= Math.abs(view.getTop() - bottomSheetBehavior.C)) {
                        i6 = 6;
                    } else {
                        i6 = 3;
                    }
                }
            }
            i6 = 5;
        } else if (f11 == 0.0f || Math.abs(f10) > Math.abs(f11)) {
            int top2 = view.getTop();
            if (!bottomSheetBehavior.f5031b) {
                int i10 = bottomSheetBehavior.C;
                if (top2 < i10) {
                    if (top2 < Math.abs(top2 - bottomSheetBehavior.E)) {
                        i6 = 3;
                    }
                } else if (Math.abs(top2 - i10) >= Math.abs(top2 - bottomSheetBehavior.E)) {
                    i6 = 4;
                }
                i6 = 6;
            } else if (Math.abs(top2 - bottomSheetBehavior.B) < Math.abs(top2 - bottomSheetBehavior.E)) {
                i6 = 3;
            } else {
                i6 = 4;
            }
        } else {
            if (!bottomSheetBehavior.f5031b) {
                int top3 = view.getTop();
                if (Math.abs(top3 - bottomSheetBehavior.C) < Math.abs(top3 - bottomSheetBehavior.E)) {
                    i6 = 6;
                }
            }
            i6 = 4;
        }
        bottomSheetBehavior.getClass();
        bottomSheetBehavior.G(view, i6, true);
    }

    @Override // tm.a
    public final int l(int i6, View view) {
        return view.getLeft();
    }

    @Override // tm.a
    public final int m(int i6, View view) {
        BottomSheetBehavior bottomSheetBehavior = this.f14858s;
        return k9.c.k(i6, bottomSheetBehavior.z(), bottomSheetBehavior.G ? bottomSheetBehavior.R : bottomSheetBehavior.E);
    }

    @Override // tm.a
    public final boolean t0(int i6, View view) {
        BottomSheetBehavior bottomSheetBehavior = this.f14858s;
        int i10 = bottomSheetBehavior.J;
        if (i10 == 1 || bottomSheetBehavior.Y) {
            return false;
        }
        if (i10 == 3 && bottomSheetBehavior.W == i6) {
            WeakReference weakReference = bottomSheetBehavior.T;
            View view2 = weakReference != null ? (View) weakReference.get() : null;
            if (view2 != null && view2.canScrollVertically(-1)) {
                return false;
            }
        }
        System.currentTimeMillis();
        WeakReference weakReference2 = bottomSheetBehavior.S;
        return weakReference2 != null && weakReference2.get() == view;
    }
}
