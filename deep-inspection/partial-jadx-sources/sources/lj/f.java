package lj;

import com.honeyspace.ui.common.Outcome;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f17143e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17144h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17145i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f17146j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(m mVar, Continuation continuation) {
        super(2, continuation);
        this.f17146j = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f17146j, continuation);
        fVar.f17145i = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x007a A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        FlowCollector flowCollector2;
        m mVar;
        Outcome outcomeSuccess;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17144h;
        m mVar2 = this.f17146j;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector3 = (FlowCollector) this.f17145i;
                uh.a.l0(obj);
                flowCollector = flowCollector3;
            } else if (i6 == 2) {
                mVar = this.f17143e;
                flowCollector2 = (FlowCollector) this.f17145i;
                uh.a.l0(obj);
                mVar.f17187p = (List) obj;
                outcomeSuccess = Outcome.Companion.success(mVar2.f17187p);
                this.f17145i = null;
                this.f17143e = null;
                this.f17144h = 3;
                if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f17145i;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f17145i = flowCollector;
        this.f17144h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        ArrayList arrayListB = m.b(mVar2);
        this.f17145i = flowCollector;
        this.f17143e = mVar2;
        this.f17144h = 2;
        Object objE = mVar2.e(arrayListB, "", this);
        if (objE == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector;
        obj = objE;
        mVar = mVar2;
        mVar.f17187p = (List) obj;
        outcomeSuccess = Outcome.Companion.success(mVar2.f17187p);
        this.f17145i = null;
        this.f17143e = null;
        this.f17144h = 3;
        if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
