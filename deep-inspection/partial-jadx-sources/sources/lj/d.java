package lj;

import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.Outcome;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17135e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f17136h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ m f17137i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f17138j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(m mVar, ComponentKey componentKey, Continuation continuation) {
        super(2, continuation);
        this.f17137i = mVar;
        this.f17138j = componentKey;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f17137i, this.f17138j, continuation);
        dVar.f17136h = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17135e;
        if (i6 != 0) {
            if (i6 == 1) {
                flowCollector = (FlowCollector) this.f17136h;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f17136h;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f17136h = flowCollector;
        this.f17135e = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.f17138j);
        m mVar = this.f17137i;
        m.c(mVar, arrayList, false);
        Outcome outcomeSuccess = Outcome.Companion.success(mVar.f17187p);
        this.f17136h = null;
        this.f17135e = 2;
        if (flowCollector.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
