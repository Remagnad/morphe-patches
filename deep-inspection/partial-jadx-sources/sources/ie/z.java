package ie;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.lang.ref.WeakReference;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class z implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b0 f14529e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WeakReference f14530h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f14531i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ sf.b f14532j;

    public z(b0 b0Var, WeakReference weakReference, TaskListViewModel taskListViewModel, sf.b bVar) {
        this.f14529e = b0Var;
        this.f14530h = weakReference;
        this.f14531i = taskListViewModel;
        this.f14532j = bVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object emit(OverviewEvent overviewEvent, Continuation continuation) {
        y yVar;
        TaskListViewModel taskListViewModel;
        if (continuation instanceof y) {
            yVar = (y) continuation;
            int i6 = yVar.f14526k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                yVar.f14526k = i6 - Integer.MIN_VALUE;
            } else {
                yVar = new y(this, continuation);
            }
        } else {
            yVar = new y(this, continuation);
        }
        Object obj = yVar.f14524i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = yVar.f14526k;
        if (i10 == 0) {
            uh.a.l0(obj);
            boolean z2 = overviewEvent instanceof OverviewEvent.OverviewToggleEvent;
            WeakReference weakReference = this.f14530h;
            b0 b0Var = this.f14529e;
            if (z2) {
                LogTagBuildersKt.info(b0Var, "OverviewToggleEvent");
                f fVar = (f) weakReference.get();
                if (fVar != null) {
                    b0Var.getClass();
                    Context context = fVar.getContext();
                    gi.k.l(context, "rv.context");
                    tf.d dVar = new tf.d(context);
                    tf.a aVar = new tf.a();
                    aVar.f23049a = "Direct switch previous app";
                    tf.d.a(dVar, aVar);
                    LogTagBuildersKt.info(fVar, "handleToggleRecents");
                    fVar.g();
                    qe.p pVar = fVar.f14350l;
                    if (pVar != null) {
                        pVar.f20923q.G = true;
                    }
                    if (fVar.getRunningTaskId() == -1) {
                        if (fVar.getChildCount() == 0) {
                            f.j(fVar, 0, 3);
                        } else {
                            fVar.q(0);
                        }
                    } else if (fVar.getChildCount() != 0) {
                        if (fVar.getChildCount() == 1) {
                            fVar.q(0);
                        } else {
                            fVar.q(1);
                        }
                    }
                }
            } else if (overviewEvent instanceof OverviewEvent.OverviewHidden) {
                LogTagBuildersKt.info(b0Var, "OverviewHidden");
                f fVar2 = (f) weakReference.get();
                if (fVar2 != null) {
                    OverviewEvent.OverviewHidden overviewHidden = (OverviewEvent.OverviewHidden) overviewEvent;
                    if (overviewHidden.getTriggeredFromAltTab() && !overviewHidden.getTriggeredFromHomeKey()) {
                        LogTagBuildersKt.info(b0Var, "OverviewHidden triggeredFromAltTab");
                        fVar2.o();
                    }
                    if (overviewHidden.getTriggeredFromHomeKey() && !overviewHidden.getTriggeredFromAltTab()) {
                        LogTagBuildersKt.info(b0Var, "OverviewHidden triggeredFromHomeKey");
                        f.j(fVar2, 0, 3);
                    }
                }
            } else {
                boolean z3 = overviewEvent instanceof OverviewEvent.ScreenTurningOff;
                TaskListViewModel taskListViewModel2 = this.f14531i;
                if (z3) {
                    LogTagBuildersKt.info(b0Var, "ScreenTurningOff");
                    TaskListViewModel.r(taskListViewModel2, 0, 3);
                } else if (overviewEvent instanceof OverviewEvent.PipStart) {
                    LogTagBuildersKt.info(b0Var, "PipStart");
                    f fVar3 = (f) weakReference.get();
                    if (fVar3 != null) {
                        taskListViewModel2.m();
                        fVar3.b(0.0f);
                        Float fBoxFloat = Boxing.boxFloat(0.0f);
                        yVar.f14522e = overviewEvent;
                        yVar.f14523h = taskListViewModel2;
                        yVar.f14526k = 1;
                        if (this.f14532j.emit(fBoxFloat, yVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        taskListViewModel = taskListViewModel2;
                    }
                }
            }
            return mm.n.f17980a;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        taskListViewModel = yVar.f14523h;
        overviewEvent = yVar.f14522e;
        uh.a.l0(obj);
        TaskListViewModel.l(taskListViewModel, null, ((OverviewEvent.PipStart) overviewEvent).getTaskId(), 1);
        return mm.n.f17980a;
    }
}
