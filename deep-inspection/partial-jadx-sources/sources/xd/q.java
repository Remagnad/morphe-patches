package xd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f25557e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25558h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25558h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q qVar = new q(this.f25558h, continuation);
        qVar.f25557e = ((Number) obj).intValue();
        return qVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f25557e;
        r0 r0Var = this.f25558h;
        int iIntValue = ((Number) r0Var.l().K.getValue()).intValue();
        mm.n nVar = mm.n.f17980a;
        if (iIntValue == 1) {
            return nVar;
        }
        LogTagBuildersKt.info(r0Var, "update navigation buttion layout type : " + i6);
        MutableStateFlow state = HoneySharedDataKt.getState(r0Var.f25562h, "WideNavi");
        if (state != null) {
            state.setValue(Boxing.boxInt(i6));
        }
        r0.h(r0Var);
        return nVar;
    }
}
