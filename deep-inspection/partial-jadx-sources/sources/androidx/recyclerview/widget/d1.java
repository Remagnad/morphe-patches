package androidx.recyclerview.widget;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class d1 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3167e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3168h;

    public d1(RecyclerView recyclerView, int i6) {
        this.f3168h = recyclerView;
        this.f3167e = i6;
    }

    @Override // java.lang.Runnable
    public final void run() {
        RecyclerView recyclerView = this.f3168h;
        if (recyclerView.mLayoutSuppressed) {
            return;
        }
        x1 x1Var = recyclerView.mLayout;
        if (x1Var == null) {
            Log.e("SeslRecyclerView", "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        boolean z2 = x1Var instanceof LinearLayoutManager;
        int i6 = this.f3167e;
        if (!z2) {
            x1Var.G0(recyclerView, recyclerView.mState, i6);
            return;
        }
        LinearLayoutManager linearLayoutManager = (LinearLayoutManager) x1Var;
        p2 p2Var = recyclerView.mState;
        linearLayoutManager.getClass();
        t0 t0Var = new t0(linearLayoutManager, recyclerView.getContext(), 0);
        recyclerView.showGoToTop();
        t0Var.f3461a = i6;
        linearLayoutManager.H0(t0Var);
        Log.d("SeslLinearLayoutManager", "smoothScroller2");
    }
}
