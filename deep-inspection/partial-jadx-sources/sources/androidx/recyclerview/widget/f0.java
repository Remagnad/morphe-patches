package androidx.recyclerview.widget;

import java.util.ArrayList;
import java.util.Collections;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements Runnable {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final ThreadLocal f3205k = new ThreadLocal();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final k0.i f3206l = new k0.i(2);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f3208h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f3209i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f3207e = new ArrayList();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f3210j = new ArrayList();

    public static t2 c(RecyclerView recyclerView, int i6, long j10) {
        boolean z2;
        int iH = recyclerView.mChildHelper.h();
        int i10 = 0;
        while (true) {
            if (i10 >= iH) {
                z2 = false;
                break;
            }
            t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(recyclerView.mChildHelper.g(i10));
            if (childViewHolderInt.mPosition == i6 && !childViewHolderInt.isInvalid()) {
                z2 = true;
                break;
            }
            i10++;
        }
        if (z2) {
            return null;
        }
        f2 f2Var = recyclerView.mRecycler;
        try {
            recyclerView.onEnterLayoutOrScroll();
            t2 t2VarM = f2Var.m(j10, i6);
            if (t2VarM != null) {
                if (!t2VarM.isBound() || t2VarM.isInvalid()) {
                    f2Var.a(t2VarM, false);
                } else {
                    f2Var.j(t2VarM.itemView);
                }
            }
            return t2VarM;
        } finally {
            recyclerView.onExitLayoutOrScroll(false);
        }
    }

    public final void a(RecyclerView recyclerView, int i6, int i10) {
        if (recyclerView.isAttachedToWindow() && this.f3208h == 0) {
            this.f3208h = recyclerView.getNanoTime();
            recyclerView.post(this);
        }
        d0 d0Var = recyclerView.mPrefetchRegistry;
        d0Var.f3163a = i6;
        d0Var.f3164b = i10;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x011a  */
    public final void b(long j10) {
        e0 e0Var;
        RecyclerView recyclerView;
        RecyclerView recyclerView2;
        e0 e0Var2;
        ArrayList arrayList = this.f3207e;
        int size = arrayList.size();
        int i6 = 0;
        for (int i10 = 0; i10 < size; i10++) {
            RecyclerView recyclerView3 = (RecyclerView) arrayList.get(i10);
            if (recyclerView3.getWindowVisibility() == 0) {
                recyclerView3.mPrefetchRegistry.b(recyclerView3, false);
                i6 += recyclerView3.mPrefetchRegistry.f3166d;
            }
        }
        ArrayList arrayList2 = this.f3210j;
        arrayList2.ensureCapacity(i6);
        int i11 = 0;
        for (int i12 = 0; i12 < size; i12++) {
            RecyclerView recyclerView4 = (RecyclerView) arrayList.get(i12);
            if (recyclerView4.getWindowVisibility() == 0) {
                d0 d0Var = recyclerView4.mPrefetchRegistry;
                int iAbs = Math.abs(d0Var.f3164b) + Math.abs(d0Var.f3163a);
                for (int i13 = 0; i13 < d0Var.f3166d * 2; i13 += 2) {
                    if (i11 >= arrayList2.size()) {
                        e0Var2 = new e0();
                        arrayList2.add(e0Var2);
                    } else {
                        e0Var2 = (e0) arrayList2.get(i11);
                    }
                    int[] iArr = d0Var.f3165c;
                    int i14 = iArr[i13 + 1];
                    e0Var2.f3188a = i14 <= iAbs;
                    e0Var2.f3189b = iAbs;
                    e0Var2.f3190c = i14;
                    e0Var2.f3191d = recyclerView4;
                    e0Var2.f3192e = iArr[i13];
                    i11++;
                }
            }
        }
        Collections.sort(arrayList2, f3206l);
        for (int i15 = 0; i15 < arrayList2.size() && (recyclerView = (e0Var = (e0) arrayList2.get(i15)).f3191d) != null; i15++) {
            t2 t2VarC = c(recyclerView, e0Var.f3192e, e0Var.f3188a ? Long.MAX_VALUE : j10);
            if (t2VarC != null && t2VarC.mNestedRecyclerView != null && t2VarC.isBound() && !t2VarC.isInvalid() && (recyclerView2 = t2VarC.mNestedRecyclerView.get()) != null) {
                if (recyclerView2.mDataSetHasChangedAfterLayout && recyclerView2.mChildHelper.h() != 0) {
                    recyclerView2.removeAndRecycleViews();
                }
                d0 d0Var2 = recyclerView2.mPrefetchRegistry;
                d0Var2.b(recyclerView2, true);
                if (d0Var2.f3166d != 0) {
                    try {
                        u0.m.a("RV Nested Prefetch");
                        p2 p2Var = recyclerView2.mState;
                        k1 k1Var = recyclerView2.mAdapter;
                        p2Var.f3366d = 1;
                        p2Var.f3367e = k1Var.getItemCount();
                        p2Var.f3369g = false;
                        p2Var.f3370h = false;
                        p2Var.f3371i = false;
                        for (int i16 = 0; i16 < d0Var2.f3166d * 2; i16 += 2) {
                            c(recyclerView2, d0Var2.f3165c[i16], j10);
                        }
                        u0.m.b();
                    } catch (Throwable th2) {
                        u0.m.b();
                        throw th2;
                    }
                }
            }
            e0Var.f3188a = false;
            e0Var.f3189b = 0;
            e0Var.f3190c = 0;
            e0Var.f3191d = null;
            e0Var.f3192e = 0;
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            u0.m.a("RV Prefetch");
            ArrayList arrayList = this.f3207e;
            if (arrayList.isEmpty()) {
                return;
            }
            int size = arrayList.size();
            long jMax = 0;
            for (int i6 = 0; i6 < size; i6++) {
                RecyclerView recyclerView = (RecyclerView) arrayList.get(i6);
                if (recyclerView.getWindowVisibility() == 0) {
                    jMax = Math.max(recyclerView.getDrawingTime(), jMax);
                }
            }
            if (jMax == 0) {
                return;
            }
            b(TimeUnit.MILLISECONDS.toNanos(jMax) + this.f3209i);
        } finally {
            this.f3208h = 0L;
            u0.m.b();
        }
    }
}
