package ka;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AppScreen;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ y1 f16372e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16372e = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u0(this.f16372e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u0) create((mm.n) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        y1 y1Var = this.f16372e;
        LogTagBuildersKt.info(y1Var, "setGoToWorkspaceTabEventHandler homeOnly: " + y1Var.f16415m.isHomeOnlySpace() + ", showWorkTab: " + y1Var.h().N0.getValue());
        boolean zIsHomeOnlySpace = y1Var.f16415m.isHomeOnlySpace();
        mm.n nVar = mm.n.f17980a;
        if (!zIsHomeOnlySpace && ((Boolean) y1Var.h().N0.getValue()).booleanValue()) {
            y1Var.getHoneyScreenManager().gotoScreen(AppScreen.Normal.INSTANCE);
            y1Var.n("Work");
        }
        return nVar;
    }
}
