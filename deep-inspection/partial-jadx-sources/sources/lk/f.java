package lk;

import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.util.GroupTask;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f17202e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FlowCollector f17203h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Outcome.Companion f17204i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17205j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f17206k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ t f17207l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17207l = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f17207l, continuation);
        fVar.f17206k = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0085 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:18:0x0086  */
    /* JADX WARN: Code duplicated, block: B:21:0x00ab A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:22:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:25:0x00cb A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:26:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:29:0x00e7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:33:0x0102 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        GroupTask.Companion companion;
        Object recentTaskData$default;
        GroupTask.Companion companion2;
        FlowCollector flowCollector2;
        List<GroupTask> listConvertTaskList;
        Outcome.Companion companion3;
        Object objWithContext;
        FlowCollector flowCollector3;
        List<GroupTask> list;
        Outcome outcomeLoading;
        List<GroupTask> list2;
        FlowCollector flowCollector4;
        Outcome.Companion companion4;
        Object objWithContext2;
        Outcome.Companion companion5;
        Outcome outcomeSuccess;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17205j;
        t tVar = this.f17207l;
        switch (i6) {
            case 0:
                uh.a.l0(obj);
                flowCollector = (FlowCollector) this.f17206k;
                Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
                this.f17206k = flowCollector;
                this.f17205j = 1;
                if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                companion = GroupTask.Companion;
                RecentTaskDataSource recentTaskDataSource = tVar.f17264j;
                this.f17206k = flowCollector;
                this.f17202e = companion;
                this.f17205j = 2;
                recentTaskData$default = RecentTaskDataSource.DefaultImpls.getRecentTaskData$default(recentTaskDataSource, false, this, 1, null);
                if (recentTaskData$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
                FlowCollector flowCollector5 = flowCollector;
                companion2 = companion;
                obj = recentTaskData$default;
                flowCollector2 = flowCollector5;
                listConvertTaskList = companion2.convertTaskList((List) obj, tVar.f17261e);
                companion3 = Outcome.Companion;
                this.f17206k = flowCollector2;
                this.f17202e = listConvertTaskList;
                this.f17203h = flowCollector2;
                this.f17204i = companion3;
                this.f17205j = 3;
                objWithContext = BuildersKt.withContext(tVar.f17270p, new p(tVar, listConvertTaskList, null), this);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                flowCollector3 = flowCollector2;
                list = listConvertTaskList;
                obj = objWithContext;
                outcomeLoading = companion3.loading(nm.m.W0((Iterable) obj));
                this.f17206k = flowCollector3;
                this.f17202e = list;
                this.f17203h = null;
                this.f17204i = null;
                this.f17205j = 4;
                if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                list2 = list;
                flowCollector4 = flowCollector3;
                companion4 = Outcome.Companion;
                this.f17206k = flowCollector4;
                this.f17202e = companion4;
                this.f17205j = 5;
                tVar.getClass();
                objWithContext2 = BuildersKt.withContext(tVar.f17270p, new o(tVar, list2, null), this);
                if (objWithContext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                companion5 = companion4;
                obj = objWithContext2;
                outcomeSuccess = companion5.success(nm.m.W0((Iterable) obj));
                this.f17206k = null;
                this.f17202e = null;
                this.f17205j = 6;
                if (flowCollector4.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 1:
                flowCollector = (FlowCollector) this.f17206k;
                uh.a.l0(obj);
                companion = GroupTask.Companion;
                RecentTaskDataSource recentTaskDataSource2 = tVar.f17264j;
                this.f17206k = flowCollector;
                this.f17202e = companion;
                this.f17205j = 2;
                recentTaskData$default = RecentTaskDataSource.DefaultImpls.getRecentTaskData$default(recentTaskDataSource2, false, this, 1, null);
                if (recentTaskData$default == coroutine_suspended) {
                    return coroutine_suspended;
                }
                FlowCollector flowCollector6 = flowCollector;
                companion2 = companion;
                obj = recentTaskData$default;
                flowCollector2 = flowCollector6;
                listConvertTaskList = companion2.convertTaskList((List) obj, tVar.f17261e);
                companion3 = Outcome.Companion;
                this.f17206k = flowCollector2;
                this.f17202e = listConvertTaskList;
                this.f17203h = flowCollector2;
                this.f17204i = companion3;
                this.f17205j = 3;
                objWithContext = BuildersKt.withContext(tVar.f17270p, new p(tVar, listConvertTaskList, null), this);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                flowCollector3 = flowCollector2;
                list = listConvertTaskList;
                obj = objWithContext;
                outcomeLoading = companion3.loading(nm.m.W0((Iterable) obj));
                this.f17206k = flowCollector3;
                this.f17202e = list;
                this.f17203h = null;
                this.f17204i = null;
                this.f17205j = 4;
                if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                list2 = list;
                flowCollector4 = flowCollector3;
                companion4 = Outcome.Companion;
                this.f17206k = flowCollector4;
                this.f17202e = companion4;
                this.f17205j = 5;
                tVar.getClass();
                objWithContext2 = BuildersKt.withContext(tVar.f17270p, new o(tVar, list2, null), this);
                if (objWithContext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                companion5 = companion4;
                obj = objWithContext2;
                outcomeSuccess = companion5.success(nm.m.W0((Iterable) obj));
                this.f17206k = null;
                this.f17202e = null;
                this.f17205j = 6;
                if (flowCollector4.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 2:
                companion2 = (GroupTask.Companion) this.f17202e;
                flowCollector2 = (FlowCollector) this.f17206k;
                uh.a.l0(obj);
                listConvertTaskList = companion2.convertTaskList((List) obj, tVar.f17261e);
                companion3 = Outcome.Companion;
                this.f17206k = flowCollector2;
                this.f17202e = listConvertTaskList;
                this.f17203h = flowCollector2;
                this.f17204i = companion3;
                this.f17205j = 3;
                objWithContext = BuildersKt.withContext(tVar.f17270p, new p(tVar, listConvertTaskList, null), this);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                flowCollector3 = flowCollector2;
                list = listConvertTaskList;
                obj = objWithContext;
                outcomeLoading = companion3.loading(nm.m.W0((Iterable) obj));
                this.f17206k = flowCollector3;
                this.f17202e = list;
                this.f17203h = null;
                this.f17204i = null;
                this.f17205j = 4;
                if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                list2 = list;
                flowCollector4 = flowCollector3;
                companion4 = Outcome.Companion;
                this.f17206k = flowCollector4;
                this.f17202e = companion4;
                this.f17205j = 5;
                tVar.getClass();
                objWithContext2 = BuildersKt.withContext(tVar.f17270p, new o(tVar, list2, null), this);
                if (objWithContext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                companion5 = companion4;
                obj = objWithContext2;
                outcomeSuccess = companion5.success(nm.m.W0((Iterable) obj));
                this.f17206k = null;
                this.f17202e = null;
                this.f17205j = 6;
                if (flowCollector4.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 3:
                companion3 = this.f17204i;
                flowCollector2 = this.f17203h;
                list = (List) this.f17202e;
                flowCollector3 = (FlowCollector) this.f17206k;
                uh.a.l0(obj);
                outcomeLoading = companion3.loading(nm.m.W0((Iterable) obj));
                this.f17206k = flowCollector3;
                this.f17202e = list;
                this.f17203h = null;
                this.f17204i = null;
                this.f17205j = 4;
                if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                list2 = list;
                flowCollector4 = flowCollector3;
                companion4 = Outcome.Companion;
                this.f17206k = flowCollector4;
                this.f17202e = companion4;
                this.f17205j = 5;
                tVar.getClass();
                objWithContext2 = BuildersKt.withContext(tVar.f17270p, new o(tVar, list2, null), this);
                if (objWithContext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                companion5 = companion4;
                obj = objWithContext2;
                outcomeSuccess = companion5.success(nm.m.W0((Iterable) obj));
                this.f17206k = null;
                this.f17202e = null;
                this.f17205j = 6;
                if (flowCollector4.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 4:
                list2 = (List) this.f17202e;
                flowCollector4 = (FlowCollector) this.f17206k;
                uh.a.l0(obj);
                companion4 = Outcome.Companion;
                this.f17206k = flowCollector4;
                this.f17202e = companion4;
                this.f17205j = 5;
                tVar.getClass();
                objWithContext2 = BuildersKt.withContext(tVar.f17270p, new o(tVar, list2, null), this);
                if (objWithContext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                companion5 = companion4;
                obj = objWithContext2;
                outcomeSuccess = companion5.success(nm.m.W0((Iterable) obj));
                this.f17206k = null;
                this.f17202e = null;
                this.f17205j = 6;
                if (flowCollector4.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 5:
                companion5 = (Outcome.Companion) this.f17202e;
                flowCollector4 = (FlowCollector) this.f17206k;
                uh.a.l0(obj);
                outcomeSuccess = companion5.success(nm.m.W0((Iterable) obj));
                this.f17206k = null;
                this.f17202e = null;
                this.f17205j = 6;
                if (flowCollector4.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 6:
                uh.a.l0(obj);
                return mm.n.f17980a;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
