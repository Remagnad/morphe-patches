package f6;

import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

/* JADX INFO: loaded from: classes.dex */
public abstract class m extends k0.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public n f10367a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f10368b;

    public m() {
        this.f10368b = 0;
    }

    @Override // k0.c
    public boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
        u(coordinatorLayout, view, i6);
        if (this.f10367a == null) {
            this.f10367a = new n(view);
        }
        n nVar = this.f10367a;
        View view2 = nVar.f10369a;
        nVar.f10370b = view2.getTop();
        nVar.f10371c = view2.getLeft();
        this.f10367a.a();
        int i10 = this.f10368b;
        if (i10 == 0) {
            return true;
        }
        this.f10367a.b(i10);
        this.f10368b = 0;
        return true;
    }

    public final int t() {
        n nVar = this.f10367a;
        if (nVar != null) {
            return nVar.f10372d;
        }
        return 0;
    }

    public void u(CoordinatorLayout coordinatorLayout, View view, int i6) {
        coordinatorLayout.r(i6, view);
    }

    public m(int i6) {
        super(0);
        this.f10368b = 0;
    }
}
