package h6;

import android.view.View;
import android.view.ViewParent;
import com.google.android.material.behavior.SwipeDismissBehavior;
import java.util.WeakHashMap;
import w6.f;
import x6.h;
import x6.m;
import x6.q;
import x6.r;
import y0.k0;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends tm.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f12736s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f12737t = -1;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ SwipeDismissBehavior f12738u;

    public a(SwipeDismissBehavior swipeDismissBehavior) {
        this.f12738u = swipeDismissBehavior;
    }

    @Override // tm.a
    public final int P(View view) {
        return view.getWidth();
    }

    @Override // tm.a
    public final void e0(int i6, View view) {
        this.f12737t = i6;
        this.f12736s = view.getLeft();
        ViewParent parent = view.getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(true);
        }
    }

    @Override // tm.a
    public final void f0(int i6) {
        f fVar = this.f12738u.f5022b;
        if (fVar != null) {
            Object obj = fVar.f24683h;
            if (i6 == 0) {
                r rVarB = r.b();
                h hVar = ((m) obj).f25214p;
                synchronized (rVarB.f25223a) {
                    if (rVarB.c(hVar)) {
                        q qVar = rVarB.f25225c;
                        if (qVar.f25221c) {
                            qVar.f25221c = false;
                            rVarB.d(qVar);
                        }
                    }
                }
                return;
            }
            if (i6 == 1 || i6 == 2) {
                r rVarB2 = r.b();
                h hVar2 = ((m) obj).f25214p;
                synchronized (rVarB2.f25223a) {
                    if (rVarB2.c(hVar2)) {
                        q qVar2 = rVarB2.f25225c;
                        if (!qVar2.f25221c) {
                            qVar2.f25221c = true;
                            rVarB2.f25224b.removeCallbacksAndMessages(qVar2);
                        }
                    }
                }
            }
        }
    }

    @Override // tm.a
    public final void g0(View view, int i6, int i10, int i11) {
        float f10 = this.f12736s;
        float width = view.getWidth();
        SwipeDismissBehavior swipeDismissBehavior = this.f12738u;
        float f11 = (width * swipeDismissBehavior.f5026f) + f10;
        float width2 = (view.getWidth() * swipeDismissBehavior.f5027g) + this.f12736s;
        float f12 = i6;
        if (f12 <= f11) {
            view.setAlpha(1.0f);
        } else if (f12 >= width2) {
            view.setAlpha(0.0f);
        } else {
            view.setAlpha(Math.min(Math.max(0.0f, 1.0f - ((f12 - f11) / (width2 - f11))), 1.0f));
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0052  */
    /* JADX WARN: Code duplicated, block: B:28:0x0054  */
    /* JADX WARN: Code duplicated, block: B:36:0x0066  */
    @Override // tm.a
    public final void h0(View view, float f10, float f11) {
        boolean z2;
        int i6;
        f fVar;
        this.f12737t = -1;
        int width = view.getWidth();
        boolean z3 = true;
        SwipeDismissBehavior swipeDismissBehavior = this.f12738u;
        if (f10 != 0.0f) {
            WeakHashMap weakHashMap = y0.f25901a;
            boolean z9 = l0.d(view) == 1;
            int i10 = swipeDismissBehavior.f5024d;
            if (i10 != 2 && (i10 != 0 ? i10 != 1 || (!z9 ? f10 < 0.0f : f10 > 0.0f) : !z9 ? f10 > 0.0f : f10 < 0.0f)) {
                z2 = false;
            } else {
                z2 = true;
            }
        } else {
            if (Math.abs(view.getLeft() - this.f12736s) >= Math.round(view.getWidth() * swipeDismissBehavior.f5025e)) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (!z2) {
            i6 = this.f12736s;
            z3 = false;
        } else if (f10 >= 0.0f) {
            int left = view.getLeft();
            int i11 = this.f12736s;
            if (left < i11) {
                i6 = this.f12736s - width;
            } else {
                i6 = i11 + width;
            }
        } else {
            i6 = this.f12736s - width;
        }
        if (swipeDismissBehavior.f5021a.s(i6, view.getTop())) {
            b bVar = new b(swipeDismissBehavior, view, z3);
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.m(view, bVar);
        } else {
            if (!z3 || (fVar = swipeDismissBehavior.f5022b) == null) {
                return;
            }
            fVar.f(view);
        }
    }

    @Override // tm.a
    public final int l(int i6, View view) {
        int width;
        int width2;
        int i10;
        int width3;
        WeakHashMap weakHashMap = y0.f25901a;
        boolean z2 = l0.d(view) == 1;
        int i11 = this.f12738u.f5024d;
        if (i11 == 0) {
            if (z2) {
                width = this.f12736s - view.getWidth();
                width2 = this.f12736s;
            } else {
                i10 = this.f12736s;
                width3 = view.getWidth();
                width = i10;
                width2 = width3 + width;
            }
        } else if (i11 != 1) {
            width = this.f12736s - view.getWidth();
            width2 = this.f12736s + view.getWidth();
        } else if (z2) {
            i10 = this.f12736s;
            width3 = view.getWidth();
            width = i10;
            width2 = width3 + width;
        } else {
            width = this.f12736s - view.getWidth();
            width2 = this.f12736s;
        }
        return Math.min(Math.max(width, i6), width2);
    }

    @Override // tm.a
    public final int m(int i6, View view) {
        return view.getTop();
    }

    @Override // tm.a
    public final boolean t0(int i6, View view) {
        int i10 = this.f12737t;
        return (i10 == -1 || i10 == i6) && this.f12738u.t(view);
    }
}
