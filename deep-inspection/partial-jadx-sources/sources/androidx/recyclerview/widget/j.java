package androidx.recyclerview.widget;

import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c1 f3256a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final i f3257b = new i();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f3258c = new ArrayList();

    public j(c1 c1Var) {
        this.f3256a = c1Var;
    }

    public final void a(View view, int i6, boolean z2) {
        c1 c1Var = this.f3256a;
        int iB = i6 < 0 ? c1Var.b() : f(i6);
        this.f3257b.e(iB, z2);
        if (z2) {
            i(view);
        }
        RecyclerView recyclerView = c1Var.f3157a;
        recyclerView.addView(view, iB);
        recyclerView.dispatchChildAttached(view);
    }

    public final void b(View view, int i6, ViewGroup.LayoutParams layoutParams, boolean z2) {
        c1 c1Var = this.f3256a;
        int iB = i6 < 0 ? c1Var.b() : f(i6);
        this.f3257b.e(iB, z2);
        if (z2) {
            i(view);
        }
        c1Var.getClass();
        t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
        RecyclerView recyclerView = c1Var.f3157a;
        if (childViewHolderInt != null) {
            if (!childViewHolderInt.isTmpDetached() && !childViewHolderInt.shouldIgnore()) {
                StringBuilder sb2 = new StringBuilder("Called attach on a child which is not detached: ");
                sb2.append(childViewHolderInt);
                throw new IllegalArgumentException(android.support.v4.media.e.k(recyclerView, sb2));
            }
            childViewHolderInt.clearTmpDetachFlag();
        }
        recyclerView.attachViewToParent(view, iB, layoutParams);
    }

    public final void c(int i6) {
        t2 childViewHolderInt;
        int iF = f(i6);
        this.f3257b.f(iF);
        c1 c1Var = this.f3256a;
        View childAt = c1Var.f3157a.getChildAt(iF);
        RecyclerView recyclerView = c1Var.f3157a;
        if (childAt != null && (childViewHolderInt = RecyclerView.getChildViewHolderInt(childAt)) != null) {
            if (childViewHolderInt.isTmpDetached() && !childViewHolderInt.shouldIgnore()) {
                StringBuilder sb2 = new StringBuilder("called detach on an already detached child ");
                sb2.append(childViewHolderInt);
                throw new IllegalArgumentException(android.support.v4.media.e.k(recyclerView, sb2));
            }
            childViewHolderInt.addFlags(256);
        }
        recyclerView.detachViewFromParent(iF);
    }

    public final View d(int i6) {
        return this.f3256a.f3157a.getChildAt(f(i6));
    }

    public final int e() {
        return this.f3256a.b() - this.f3258c.size();
    }

    public final int f(int i6) {
        if (i6 < 0) {
            return -1;
        }
        int iB = this.f3256a.b();
        int i10 = i6;
        while (i10 < iB) {
            i iVar = this.f3257b;
            int iB2 = i6 - (i10 - iVar.b(i10));
            if (iB2 == 0) {
                while (iVar.d(i10)) {
                    i10++;
                }
                return i10;
            }
            i10 += iB2;
        }
        return -1;
    }

    public final View g(int i6) {
        return this.f3256a.f3157a.getChildAt(i6);
    }

    public final int h() {
        return this.f3256a.b();
    }

    public final void i(View view) {
        this.f3258c.add(view);
        c1 c1Var = this.f3256a;
        c1Var.getClass();
        t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
        if (childViewHolderInt != null) {
            childViewHolderInt.onEnteredHiddenState(c1Var.f3157a);
        }
    }

    public final boolean j(View view) {
        return this.f3258c.contains(view);
    }

    public final void k(View view) {
        if (this.f3258c.remove(view)) {
            c1 c1Var = this.f3256a;
            c1Var.getClass();
            t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
            if (childViewHolderInt != null) {
                childViewHolderInt.onLeftHiddenState(c1Var.f3157a);
            }
        }
    }

    public final String toString() {
        return this.f3257b.toString() + ", hidden list:" + this.f3258c.size();
    }
}
