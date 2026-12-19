package androidx.recyclerview.widget;

import android.view.View;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class t1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r1 f3455e = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f3456h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f3457i = null;

    public static void b(t2 t2Var) {
        int i6 = t2Var.mFlags & 14;
        if (!t2Var.isInvalid() && (i6 & 4) == 0) {
            t2Var.getOldPosition();
            t2Var.getAbsoluteAdapterPosition();
        }
    }

    public abstract boolean a(t2 t2Var, t2 t2Var2, s1 s1Var, s1 s1Var2);

    public abstract boolean c(t2 t2Var, List list);

    public final void d(t2 t2Var) {
        r1 r1Var = this.f3455e;
        if (r1Var != null) {
            c1 c1Var = (c1) r1Var;
            c1Var.getClass();
            t2Var.setIsRecyclable(true);
            if (t2Var.mShadowedHolder != null && t2Var.mShadowingHolder == null) {
                t2Var.mShadowedHolder = null;
            }
            t2Var.mShadowingHolder = null;
            RecyclerView recyclerView = c1Var.f3157a;
            for (u1 u1Var : recyclerView.mItemDecorations) {
                if (u1Var instanceof n0) {
                    ((n0) u1Var).n(t2Var, false);
                }
            }
            if (t2Var.shouldBeKeptAsChild() || recyclerView.removeAnimatingView(t2Var.itemView) || !t2Var.isTmpDetached()) {
                return;
            }
            recyclerView.removeDetachedView(t2Var.itemView, false);
        }
    }

    public final void e() {
        ArrayList arrayList = this.f3456h;
        if (arrayList.size() <= 0) {
            arrayList.clear();
        } else {
            android.support.v4.media.e.w(arrayList.get(0));
            throw null;
        }
    }

    public abstract void f(t2 t2Var);

    public abstract void g();

    public abstract void h();

    public abstract long i();

    public abstract boolean j();

    public abstract void k();
}
