package dc;

import android.app.SemActivityTaskManager;
import hc.q1;
import of.b5;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f8734e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f8735h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o(int i6, Object obj) {
        super(0);
        this.f8734e = i6;
        this.f8735h = obj;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f8734e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            case 2:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() {
        int i6 = this.f8734e;
        Object obj = this.f8735h;
        switch (i6) {
            case 0:
                SemActivityTaskManager.getInstance().unregisterTaskChangeCallback((p) obj);
                break;
            case 1:
                q1 q1Var = (q1) obj;
                q1.f(q1Var).a(q1Var.getContext().getResources().getConfiguration().semDisplayDeviceType);
                break;
            case 2:
                SemActivityTaskManager.getInstance().unregisterTaskChangeCallback((p) obj);
                break;
            default:
                b5 b5Var = (b5) obj;
                b5Var.j().a(b5Var.getContext().getResources().getConfiguration().semDisplayDeviceType);
                break;
        }
    }
}
