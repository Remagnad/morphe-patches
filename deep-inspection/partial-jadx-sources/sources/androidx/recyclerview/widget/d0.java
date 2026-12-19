package androidx.recyclerview.widget;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3163a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3164b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[] f3165c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3166d;

    public final void a(int i6, int i10) {
        if (i6 < 0) {
            throw new IllegalArgumentException("Layout positions must be non-negative");
        }
        if (i10 < 0) {
            throw new IllegalArgumentException("Pixel distance must be non-negative");
        }
        int i11 = this.f3166d * 2;
        int[] iArr = this.f3165c;
        if (iArr == null) {
            int[] iArr2 = new int[4];
            this.f3165c = iArr2;
            Arrays.fill(iArr2, -1);
        } else if (i11 >= iArr.length) {
            int[] iArr3 = new int[i11 * 2];
            this.f3165c = iArr3;
            System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
        }
        int[] iArr4 = this.f3165c;
        iArr4[i11] = i6;
        iArr4[i11 + 1] = i10;
        this.f3166d++;
    }

    public final void b(RecyclerView recyclerView, boolean z2) {
        this.f3166d = 0;
        int[] iArr = this.f3165c;
        if (iArr != null) {
            Arrays.fill(iArr, -1);
        }
        x1 x1Var = recyclerView.mLayout;
        if (recyclerView.mAdapter == null || x1Var == null || !x1Var.f3511o) {
            return;
        }
        if (z2) {
            if (!recyclerView.mAdapterHelper.g()) {
                x1Var.m(recyclerView.mAdapter.getItemCount(), this);
            }
        } else if (!recyclerView.hasPendingAdapterUpdates()) {
            x1Var.l(this.f3163a, this.f3164b, recyclerView.mState, this);
        }
        int i6 = this.f3166d;
        if (i6 > x1Var.f3512p) {
            x1Var.f3512p = i6;
            x1Var.f3513q = z2;
            recyclerView.mRecycler.o();
        }
    }
}
