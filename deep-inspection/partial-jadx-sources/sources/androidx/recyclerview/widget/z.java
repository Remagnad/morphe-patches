package androidx.recyclerview.widget;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;

/* JADX INFO: loaded from: classes.dex */
public final class z extends c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3557a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f3558b;

    public /* synthetic */ z(int i6, Object obj) {
        this.f3557a = i6;
        this.f3558b = obj;
    }

    @Override // androidx.recyclerview.widget.c2
    public final void b(RecyclerView recyclerView, int i6, int i10) {
        cc.c cVar;
        int i11 = this.f3557a;
        Object obj = this.f3558b;
        switch (i11) {
            case 0:
                c0 c0Var = (c0) obj;
                int iComputeHorizontalScrollOffset = recyclerView.computeHorizontalScrollOffset();
                int iComputeVerticalScrollOffset = recyclerView.computeVerticalScrollOffset();
                int iComputeVerticalScrollRange = c0Var.f3150s.computeVerticalScrollRange();
                int i12 = c0Var.f3149r;
                int i13 = iComputeVerticalScrollRange - i12;
                int i14 = c0Var.f3132a;
                c0Var.f3151t = i13 > 0 && i12 >= i14;
                int iComputeHorizontalScrollRange = c0Var.f3150s.computeHorizontalScrollRange();
                int i15 = c0Var.f3148q;
                boolean z2 = iComputeHorizontalScrollRange - i15 > 0 && i15 >= i14;
                c0Var.f3152u = z2;
                boolean z3 = c0Var.f3151t;
                if (z3 || z2) {
                    if (z3) {
                        float f10 = i12;
                        c0Var.f3143l = (int) ((((f10 / 2.0f) + iComputeVerticalScrollOffset) * f10) / iComputeVerticalScrollRange);
                        c0Var.f3142k = Math.min(i12, (i12 * i12) / iComputeVerticalScrollRange);
                    }
                    if (c0Var.f3152u) {
                        float f11 = iComputeHorizontalScrollOffset;
                        float f12 = i15;
                        c0Var.f3146o = (int) ((((f12 / 2.0f) + f11) * f12) / iComputeHorizontalScrollRange);
                        c0Var.f3145n = Math.min(i15, (i15 * i15) / iComputeHorizontalScrollRange);
                    }
                    int i16 = c0Var.f3153v;
                    if (i16 == 0 || i16 == 1) {
                        c0Var.l(1);
                    }
                } else if (c0Var.f3153v != 0) {
                    c0Var.l(0);
                }
                break;
            default:
                gi.k.m(recyclerView, "recyclerView");
                RunningTaskViewModel runningTaskViewModel = ((ec.e) obj).f9677i;
                if (runningTaskViewModel != null && (cVar = runningTaskViewModel.f7033q) != null) {
                    cVar.a(null, 0L);
                    break;
                }
                break;
        }
    }
}
