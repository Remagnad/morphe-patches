package androidx.recyclerview.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class p0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public z0 f3356a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3357b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3358c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f3359d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f3360e;

    public p0() {
        d();
    }

    public final void a() {
        this.f3358c = this.f3359d ? this.f3356a.h() : this.f3356a.j();
    }

    public final void b(int i6, View view) {
        if (this.f3359d) {
            this.f3358c = this.f3356a.l() + this.f3356a.d(view);
        } else {
            this.f3358c = this.f3356a.f(view);
        }
        this.f3357b = i6;
    }

    public final void c(int i6, View view) {
        int iL = this.f3356a.l();
        if (iL >= 0) {
            b(i6, view);
            return;
        }
        this.f3357b = i6;
        if (!this.f3359d) {
            int iF = this.f3356a.f(view);
            int iJ = iF - this.f3356a.j();
            this.f3358c = iF;
            if (iJ > 0) {
                int iH = (this.f3356a.h() - Math.min(0, (this.f3356a.h() - iL) - this.f3356a.d(view))) - (this.f3356a.e(view) + iF);
                if (iH < 0) {
                    this.f3358c -= Math.min(iJ, -iH);
                    return;
                }
                return;
            }
            return;
        }
        int iH2 = (this.f3356a.h() - iL) - this.f3356a.d(view);
        this.f3358c = this.f3356a.h() - iH2;
        if (iH2 > 0) {
            int iE = this.f3358c - this.f3356a.e(view);
            int iJ2 = this.f3356a.j();
            int iMin = iE - (Math.min(this.f3356a.f(view) - iJ2, 0) + iJ2);
            if (iMin < 0) {
                this.f3358c = Math.min(iH2, -iMin) + this.f3358c;
            }
        }
    }

    public final void d() {
        this.f3357b = -1;
        this.f3358c = Integer.MIN_VALUE;
        this.f3359d = false;
        this.f3360e = false;
    }

    public final String toString() {
        return "AnchorInfo{mPosition=" + this.f3357b + ", mCoordinate=" + this.f3358c + ", mLayoutFromEnd=" + this.f3359d + ", mValid=" + this.f3360e + '}';
    }
}
