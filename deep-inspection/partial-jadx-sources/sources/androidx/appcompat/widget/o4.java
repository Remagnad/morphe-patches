package androidx.appcompat.widget;

import android.content.Context;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class o4 implements k.z {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k.l f1204e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public k.n f1205h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Toolbar f1206i;

    public o4(Toolbar toolbar) {
        this.f1206i = toolbar;
    }

    @Override // k.z
    public final void b(k.l lVar, boolean z2) {
    }

    @Override // k.z
    public final boolean c(k.n nVar) {
        Toolbar toolbar = this.f1206i;
        toolbar.c();
        ViewParent parent = toolbar.f928n.getParent();
        if (parent != toolbar) {
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(toolbar.f928n);
            }
            toolbar.addView(toolbar.f928n);
        }
        View actionView = nVar.getActionView();
        toolbar.f929o = actionView;
        this.f1205h = nVar;
        ViewParent parent2 = actionView.getParent();
        if (parent2 != toolbar) {
            if (parent2 instanceof ViewGroup) {
                ((ViewGroup) parent2).removeView(toolbar.f929o);
            }
            p4 p4Var = new p4();
            p4Var.f9918a = (toolbar.f934t & 112) | 8388611;
            p4Var.f1228b = 2;
            toolbar.f929o.setLayoutParams(p4Var);
            toolbar.addView(toolbar.f929o);
        }
        int childCount = toolbar.getChildCount();
        while (true) {
            childCount--;
            if (childCount < 0) {
                break;
            }
            View childAt = toolbar.getChildAt(childCount);
            if (((p4) childAt.getLayoutParams()).f1228b != 2 && childAt != toolbar.f919e) {
                toolbar.removeViewAt(childCount);
                toolbar.K.add(childAt);
            }
        }
        toolbar.requestLayout();
        nVar.C = true;
        nVar.f15959n.p(false);
        KeyEvent.Callback callback = toolbar.f929o;
        if (callback instanceof j.d) {
            ((j.d) callback).b();
        }
        toolbar.r();
        return true;
    }

    @Override // k.z
    public final boolean d(k.f0 f0Var) {
        return false;
    }

    @Override // k.z
    public final boolean e(k.n nVar) {
        Toolbar toolbar = this.f1206i;
        KeyEvent.Callback callback = toolbar.f929o;
        if (callback instanceof j.d) {
            ((j.d) callback).e();
        }
        toolbar.removeView(toolbar.f929o);
        toolbar.removeView(toolbar.f928n);
        toolbar.f929o = null;
        ArrayList arrayList = toolbar.K;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                arrayList.clear();
                this.f1205h = null;
                toolbar.requestLayout();
                nVar.C = false;
                nVar.f15959n.p(false);
                toolbar.r();
                return true;
            }
            toolbar.addView((View) arrayList.get(size));
        }
    }

    @Override // k.z
    public final boolean f() {
        return false;
    }

    @Override // k.z
    public final void g() {
        if (this.f1205h != null) {
            k.l lVar = this.f1204e;
            boolean z2 = false;
            if (lVar != null) {
                int size = lVar.size();
                for (int i6 = 0; i6 < size; i6++) {
                    if (this.f1204e.getItem(i6) == this.f1205h) {
                        z2 = true;
                        break;
                    }
                }
            }
            if (z2) {
                return;
            }
            e(this.f1205h);
        }
    }

    @Override // k.z
    public final void i(Context context, k.l lVar) {
        k.n nVar;
        k.l lVar2 = this.f1204e;
        if (lVar2 != null && (nVar = this.f1205h) != null) {
            lVar2.d(nVar);
        }
        this.f1204e = lVar;
    }
}
