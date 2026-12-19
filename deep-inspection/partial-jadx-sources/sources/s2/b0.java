package s2;

import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.u2;
import androidx.recyclerview.widget.v2;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends v2 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final RecyclerView f21856i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final u2 f21857j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a0 f21858k;

    public b0(RecyclerView recyclerView) {
        super(recyclerView);
        this.f21857j = this.f3487h;
        this.f21858k = new a0(0, this);
        this.f21856i = recyclerView;
    }

    @Override // androidx.recyclerview.widget.v2
    public final y0.c a() {
        return this.f21858k;
    }
}
