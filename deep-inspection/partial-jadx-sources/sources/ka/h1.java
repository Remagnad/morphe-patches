package ka;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16270e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16271h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16271h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h1 h1Var = new h1(this.f16271h, continuation);
        h1Var.f16270e = obj;
        return h1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h1 h1Var = (h1) create((HomeUpDataSource.PageLoopingData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.PageLoopingData pageLoopingData = (HomeUpDataSource.PageLoopingData) this.f16270e;
        String str = "pageLooping : " + pageLoopingData.getEnabled();
        y1 y1Var = this.f16271h;
        LogTagBuildersKt.info(y1Var, str);
        if (!pageLoopingData.getEnabled()) {
            ga.c cVar = y1Var.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            cVar.f12092h.resetScroll();
        }
        return mm.n.f17980a;
    }
}
