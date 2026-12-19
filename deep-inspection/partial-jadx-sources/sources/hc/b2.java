package hc;

import com.honeyspace.common.data.PanelState;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class b2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i2 f13216e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b2(i2 i2Var, Continuation continuation) {
        super(2, continuation);
        this.f13216e = i2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b2(this.f13216e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b2 b2Var = (b2) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        b2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i2 i2Var = this.f13216e;
        i2Var.notifyDataSetChanged();
        i2.d(i2Var, PanelState.UPDATE_POSITION);
        return mm.n.f17980a;
    }
}
