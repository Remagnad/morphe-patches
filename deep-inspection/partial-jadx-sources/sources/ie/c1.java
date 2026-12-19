package ie;

import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q1 f14327e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ de.k f14328h;

    public c1(q1 q1Var, de.k kVar) {
        this.f14327e = q1Var;
        this.f14328h = kVar;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        boolean enabled = ((HomeUpDataSource.HomeUpFeature) obj).getEnabled();
        q1 q1Var = this.f14327e;
        q1Var.f14452u = enabled;
        TaskListContainerView taskListContainerView = q1Var.A;
        if (taskListContainerView == null) {
            gi.k.Z("containerView");
            throw null;
        }
        boolean zA = q1.a(q1Var);
        de.a aVar = this.f14328h.f8795e;
        gi.k.l(aVar, "clearAllContainer");
        taskListContainerView.b(zA, aVar, q1Var.f14454x, q1Var.w, q1Var.f14455y, q1Var.f14456z);
        return mm.n.f17980a;
    }
}
