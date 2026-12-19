package fd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f11097e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11098h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11098h = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m0 m0Var = new m0(this.f11098h, continuation);
        m0Var.f11097e = ((Boolean) obj).booleanValue();
        return m0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m0 m0Var = (m0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        m0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f11097e;
        v0 v0Var = this.f11098h;
        LogTagBuildersKt.info(v0Var, "setAutoRotationSubscriptionEventHandler value : " + z2);
        if (z2) {
            IntelligentPlatformManager intelligentPlatformManager = v0Var.f11142j;
            cd.g gVar = v0Var.e().f7146s;
            if (gVar != null && gVar.f4549e) {
                intelligentPlatformManager.subscribeWidgetFocus(v0Var.getHoneyData().getId());
            }
        } else {
            IntelligentPlatformManager intelligentPlatformManager2 = v0Var.f11142j;
            cd.g gVar2 = v0Var.e().f7146s;
            if (gVar2 != null && gVar2.f4549e) {
                intelligentPlatformManager2.unsubscribeWidgetFocus(v0Var.getHoneyData().getId());
            }
        }
        return mm.n.f17980a;
    }
}
