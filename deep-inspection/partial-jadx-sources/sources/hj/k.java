package hj;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13752e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13753h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ r0 f13754i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(z zVar, r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f13753h = zVar;
        this.f13754i = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f13753h, this.f13754i, continuation);
        kVar.f13752e = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((List) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = (List) this.f13752e;
        z zVar = this.f13753h;
        LogTagBuildersKt.info(zVar, "update: recentItems=" + list);
        zVar.A = false;
        boolean zIsEmpty = list.isEmpty();
        mm.n nVar = mm.n.f17980a;
        if (zIsEmpty) {
            return nVar;
        }
        k9.c.U0(this.f13754i, list, ((Number) zVar.f13824h.f7784y.getValue()).intValue());
        return nVar;
    }
}
