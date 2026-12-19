package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class z2 extends c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f3560a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b1 f3561b;

    public z2(b1 b1Var) {
        this.f3561b = b1Var;
    }

    @Override // androidx.recyclerview.widget.c2
    public final void a(RecyclerView recyclerView, int i6) {
        if (i6 == 0 && this.f3560a) {
            this.f3560a = false;
            this.f3561b.h();
        }
    }

    @Override // androidx.recyclerview.widget.c2
    public final void b(RecyclerView recyclerView, int i6, int i10) {
        if (i6 == 0 && i10 == 0) {
            return;
        }
        this.f3560a = true;
    }
}
