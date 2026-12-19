package androidx.recyclerview.widget;

import android.widget.SectionIndexer;
import java.util.ArrayList;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class h2 extends m1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3245a;

    public h2(RecyclerView recyclerView) {
        this.f3245a = recyclerView;
    }

    @Override // androidx.recyclerview.widget.m1
    public final void a() {
        RecyclerView recyclerView = this.f3245a;
        recyclerView.assertNotInLayoutOrScroll(null);
        recyclerView.mState.f3368f = true;
        recyclerView.processDataSetCompletelyChanged(true);
        if (!recyclerView.mAdapterHelper.g()) {
            recyclerView.requestLayout();
        }
        if (recyclerView.mFastScroller != null) {
            recyclerView.mFastScroller.H = null;
        }
        if (recyclerView.mIndexTip != null) {
            q1 q1Var = recyclerView.mIndexTip;
            int i6 = q1.K;
            SectionIndexer sectionIndexer = q1Var.C;
            if (sectionIndexer == null) {
                return;
            }
            Object[] sections = sectionIndexer.getSections();
            q1Var.B = sections;
            if (sections == null) {
                throw new IllegalStateException("Section is null. This array, or its contents should be non-null");
            }
            q1Var.b();
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0028  */
    /* JADX WARN: Code duplicated, block: B:12:? A[RETURN, SYNTHETIC] */
    @Override // androidx.recyclerview.widget.m1
    public final void b(int i6, int i10, Object obj) {
        RecyclerView recyclerView = this.f3245a;
        recyclerView.assertNotInLayoutOrScroll(null);
        b bVar = recyclerView.mAdapterHelper;
        boolean z2 = true;
        if (i10 >= 1) {
            ArrayList arrayList = bVar.f3116b;
            arrayList.add(bVar.h(4, i6, i10, obj));
            bVar.f3120f |= 4;
            if (arrayList.size() != 1) {
            }
            if (z2) {
                g();
            }
        }
        bVar.getClass();
        z2 = false;
        if (z2) {
            g();
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0027  */
    /* JADX WARN: Code duplicated, block: B:12:? A[RETURN, SYNTHETIC] */
    @Override // androidx.recyclerview.widget.m1
    public final void c(int i6, int i10) {
        RecyclerView recyclerView = this.f3245a;
        recyclerView.assertNotInLayoutOrScroll(null);
        b bVar = recyclerView.mAdapterHelper;
        boolean z2 = true;
        if (i10 >= 1) {
            ArrayList arrayList = bVar.f3116b;
            arrayList.add(bVar.h(1, i6, i10, null));
            bVar.f3120f |= 1;
            if (arrayList.size() != 1) {
            }
            if (z2) {
                g();
            }
        }
        bVar.getClass();
        z2 = false;
        if (z2) {
            g();
        }
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0026  */
    @Override // androidx.recyclerview.widget.m1
    public final void d(int i6, int i10) {
        boolean z2;
        RecyclerView recyclerView = this.f3245a;
        recyclerView.assertNotInLayoutOrScroll(null);
        b bVar = recyclerView.mAdapterHelper;
        bVar.getClass();
        if (i6 != i10) {
            ArrayList arrayList = bVar.f3116b;
            arrayList.add(bVar.h(8, i6, i10, null));
            bVar.f3120f |= 8;
            z2 = arrayList.size() == 1;
        }
        if (z2) {
            g();
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0028  */
    /* JADX WARN: Code duplicated, block: B:12:? A[RETURN, SYNTHETIC] */
    @Override // androidx.recyclerview.widget.m1
    public final void e(int i6, int i10) {
        RecyclerView recyclerView = this.f3245a;
        recyclerView.assertNotInLayoutOrScroll(null);
        b bVar = recyclerView.mAdapterHelper;
        boolean z2 = true;
        if (i10 >= 1) {
            ArrayList arrayList = bVar.f3116b;
            arrayList.add(bVar.h(2, i6, i10, null));
            bVar.f3120f |= 2;
            if (arrayList.size() != 1) {
            }
            if (z2) {
                g();
            }
        }
        bVar.getClass();
        z2 = false;
        if (z2) {
            g();
        }
    }

    @Override // androidx.recyclerview.widget.m1
    public final void f() {
        k1 k1Var;
        RecyclerView recyclerView = this.f3245a;
        if (recyclerView.mPendingSavedState == null || (k1Var = recyclerView.mAdapter) == null || !k1Var.canRestoreState()) {
            return;
        }
        recyclerView.requestLayout();
    }

    public final void g() {
        boolean z2 = RecyclerView.POST_UPDATES_ON_ANIMATION;
        RecyclerView recyclerView = this.f3245a;
        if (!z2 || !recyclerView.mHasFixedSize || !recyclerView.mIsAttached) {
            recyclerView.mAdapterUpdateDuringMeasure = true;
            recyclerView.requestLayout();
        } else {
            Runnable runnable = recyclerView.mUpdateChildViewsRunnable;
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.m(recyclerView, runnable);
        }
    }
}
