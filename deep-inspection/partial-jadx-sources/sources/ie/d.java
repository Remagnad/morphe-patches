package ie;

import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.c2;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ f f14329a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.a f14330b;

    public d(f fVar, um.a aVar) {
        this.f14329a = fVar;
        this.f14330b = aVar;
    }

    @Override // androidx.recyclerview.widget.c2
    public final void a(RecyclerView recyclerView, int i6) {
        gi.k.m(recyclerView, "recyclerView");
        if (i6 == 0) {
            this.f14329a.removeOnScrollListener(this);
            this.f14330b.mo181invoke();
        }
    }
}
