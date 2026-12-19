package dj;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import f3.l0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8970e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f8971h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ y f8972i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(y yVar, Continuation continuation) {
        super(2, continuation);
        this.f8972i = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f8972i, continuation);
        fVar.f8971h = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8970e;
        mm.n nVar = mm.n.f17980a;
        int i10 = 0;
        y yVar = this.f8972i;
        if (i6 != 0) {
            if (i6 == 1) {
                flowCollector = (FlowCollector) this.f8971h;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f8971h;
        LogTagBuildersKt.info(yVar, "getFavoriteItems");
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f8971h = flowCollector;
        this.f8970e = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        ui.h hVar = (ui.h) yVar.f9075k;
        hVar.getClass();
        Flow flowDistinctUntilChanged = FlowKt.distinctUntilChanged(gi.k.s(hVar.f24117a, new String[]{ParserConstants.TAG_ITEM}, new ui.e(hVar, l0.Y(0, "SELECT * FROM item WHERE container_id == -1 ORDER BY position"), i10)));
        e eVar = new e(flowCollector, yVar);
        this.f8971h = null;
        this.f8970e = 2;
        Object objCollect = flowDistinctUntilChanged.collect(new i(eVar, yVar), this);
        if (objCollect != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            objCollect = nVar;
        }
        return objCollect == coroutine_suspended ? coroutine_suspended : nVar;
    }
}
