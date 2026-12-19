package u9;

import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o f23757e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ wh.b f23758h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ c f23759i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(o oVar, wh.b bVar, c cVar, Continuation continuation) {
        super(2, continuation);
        this.f23757e = oVar;
        this.f23758h = bVar;
        this.f23759i = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f23757e, this.f23758h, this.f23759i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l lVar = (l) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = o.f23765l;
        o oVar = this.f23757e;
        oVar.y(this.f23758h, this.f23759i);
        Job job = oVar.f23767k;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        return mm.n.f17980a;
    }
}
