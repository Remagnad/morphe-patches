package j3;

import android.view.View;
import android.view.ViewGroup;
import s2.u;

/* JADX INFO: loaded from: classes.dex */
public final class c extends tm.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ h f14723s;

    public c(h hVar) {
        this.f14723s = hVar;
    }

    @Override // tm.a
    public final int P(View view) {
        return this.f14723s.f14750p;
    }

    @Override // tm.a
    public final void d0(int i6) {
        h hVar = this.f14723s;
        hVar.f14756v.c(i6, hVar.f14747m);
    }

    @Override // tm.a
    public final void e0(int i6, View view) {
        h hVar = this.f14723s;
        int childCount = hVar.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = hVar.getChildAt(i10);
            if (childAt.getVisibility() == 4) {
                childAt.setVisibility(0);
            }
        }
    }

    @Override // tm.a
    public final void f0(int i6) {
        h hVar = this.f14723s;
        if (hVar.f14756v.f1704a == 0) {
            hVar.E = false;
            float f10 = hVar.f14748n;
            if (f10 != 0.0f) {
                View view = hVar.f14747m;
                hVar.H = f10;
                e eVar = hVar.f14755u;
                if (eVar != null && view != null) {
                    ((u) eVar).b(true);
                }
                hVar.sendAccessibilityEvent(32);
                hVar.w = true;
                return;
            }
            hVar.k(hVar.f14747m);
            View view2 = hVar.f14747m;
            hVar.H = hVar.f14748n;
            e eVar2 = hVar.f14755u;
            if (eVar2 != null && view2 != null) {
                ((u) eVar2).b(false);
            }
            hVar.sendAccessibilityEvent(32);
            hVar.w = false;
        }
    }

    @Override // tm.a
    public final void g0(View view, int i6, int i10, int i11) {
        h hVar = this.f14723s;
        float f10 = hVar.H;
        if (f10 != 0.0f || hVar.S <= 0 || hVar.f14748n <= 0.2f) {
            if (f10 == 1.0f && hVar.S < 0 && hVar.f14748n < 0.8f && i11 > 0) {
                return;
            }
        } else if (i11 < 0) {
            return;
        }
        hVar.f(i6);
        hVar.invalidate();
    }

    @Override // tm.a
    public final void h0(View view, float f10, float f11) {
        int paddingLeft;
        d dVar = (d) view.getLayoutParams();
        h hVar = this.f14723s;
        if (hVar.d()) {
            int paddingRight = hVar.getPaddingRight() + ((ViewGroup.MarginLayoutParams) dVar).rightMargin;
            if (f10 < 0.0f || (f10 == 0.0f && hVar.f14748n > 0.5f)) {
                paddingRight += hVar.f14750p;
            }
            paddingLeft = (hVar.getWidth() - paddingRight) - hVar.f14747m.getWidth();
        } else {
            paddingLeft = ((ViewGroup.MarginLayoutParams) dVar).leftMargin + hVar.getPaddingLeft();
            if (f10 > 0.0f || (f10 == 0.0f && hVar.f14748n > 0.5f)) {
                paddingLeft += hVar.f14750p;
            }
        }
        hVar.f14756v.s(paddingLeft, view.getTop());
        hVar.invalidate();
    }

    @Override // tm.a
    public final int l(int i6, View view) {
        h hVar = this.f14723s;
        d dVar = (d) hVar.f14747m.getLayoutParams();
        if (!hVar.d()) {
            int paddingLeft = hVar.getPaddingLeft() + ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
            return Math.min(Math.max(i6, paddingLeft), hVar.f14750p + paddingLeft);
        }
        int width = hVar.getWidth() - (hVar.f14747m.getWidth() + (hVar.getPaddingRight() + ((ViewGroup.MarginLayoutParams) dVar).rightMargin));
        return Math.max(Math.min(i6, width), width - hVar.f14750p);
    }

    @Override // tm.a
    public final int m(int i6, View view) {
        return view.getTop();
    }

    @Override // tm.a
    public final boolean t0(int i6, View view) {
        if (this.f14723s.f14751q) {
            return false;
        }
        return ((d) view.getLayoutParams()).f14726b;
    }
}
