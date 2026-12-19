package androidx.recyclerview.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class c1 implements i3, r1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3157a;

    public /* synthetic */ c1(RecyclerView recyclerView) {
        this.f3157a = recyclerView;
    }

    public final void a(a aVar) {
        int i6 = aVar.f3098a;
        RecyclerView recyclerView = this.f3157a;
        if (i6 == 1) {
            recyclerView.mLayout.d0(aVar.f3099b, aVar.f3101d);
            return;
        }
        if (i6 == 2) {
            recyclerView.mLayout.g0(aVar.f3099b, aVar.f3101d);
        } else if (i6 == 4) {
            recyclerView.mLayout.i0(recyclerView, aVar.f3099b, aVar.f3101d);
        } else {
            if (i6 != 8) {
                return;
            }
            recyclerView.mLayout.f0(aVar.f3099b, aVar.f3101d);
        }
    }

    public final int b() {
        return this.f3157a.getChildCount();
    }

    public final void c(int i6) {
        RecyclerView recyclerView = this.f3157a;
        View childAt = recyclerView.getChildAt(i6);
        if (childAt != null) {
            recyclerView.dispatchChildDetached(childAt);
            childAt.clearAnimation();
        }
        recyclerView.removeViewAt(i6);
    }
}
