package of;

import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneSwitch;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19252e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneSwitch f19253h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(MinusOneSwitch minusOneSwitch, Continuation continuation) {
        super(2, continuation);
        this.f19253h = minusOneSwitch;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f19253h, continuation);
        sVar.f19252e = ((Boolean) obj).booleanValue();
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s sVar = (s) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        sVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19253h.getSwitch().setChecked(this.f19252e);
        return mm.n.f17980a;
    }
}
