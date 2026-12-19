package lk;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17199e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ FlowCollector f17200h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Throwable f17201i;

    public e(Continuation continuation) {
        super(3, continuation);
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        e eVar = new e((Continuation) obj3);
        eVar.f17200h = (FlowCollector) obj;
        eVar.f17201i = (Throwable) obj2;
        return eVar.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17199e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = this.f17200h;
            Outcome outcomeFailure = Outcome.Companion.failure(this.f17201i);
            this.f17200h = null;
            this.f17199e = 1;
            if (flowCollector.emit(outcomeFailure, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
