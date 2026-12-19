package ie;

import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14381e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f14382h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i1(q1 q1Var, int i6) {
        super(0);
        this.f14381e = i6;
        this.f14382h = q1Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f14381e;
        q1 q1Var = this.f14382h;
        switch (i6) {
            case 0:
                TaskListViewModel.r(q1Var.g(), 1, 1);
                return mm.n.f17980a;
            default:
                T value = q1Var.g().f7330m0.getValue();
                gi.k.k(value, "null cannot be cast to non-null type kotlin.Int");
                return new u0(((Integer) value).intValue(), q1Var.g(), (TaskViewModel) q1Var.f14451t.getValue(), q1Var, q1Var.getAccessibilityUtils(), q1Var.f14439h);
        }
    }
}
