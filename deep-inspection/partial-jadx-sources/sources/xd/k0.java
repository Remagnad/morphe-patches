package xd;

import com.honeyspace.sdk.HoneySharedDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r0 f25531e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25531e = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k0(this.f25531e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        MutableStateFlow state;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        r0 r0Var = this.f25531e;
        boolean z2 = r0Var.f25569o.f25492o != null;
        mm.n nVar = mm.n.f17980a;
        if (z2) {
            return nVar;
        }
        MutableStateFlow state2 = HoneySharedDataKt.getState(r0Var.f25562h, "IsTaskbarStashed");
        if (gi.k.d(state2 != null ? (Boolean) state2.getValue() : null, Boxing.boxBoolean(false)) && r0Var.f25569o.f25493p && (state = HoneySharedDataKt.getState(r0Var.f25562h, "IsTaskbarStashed")) != null) {
            state.setValue(Boxing.boxBoolean(r0Var.f25569o.f25493p));
        }
        return nVar;
    }
}
