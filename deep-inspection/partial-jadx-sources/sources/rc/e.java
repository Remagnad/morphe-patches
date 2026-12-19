package rc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.core.repository.b1;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21615e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f21616h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h f21617i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(h hVar, Continuation continuation) {
        super(2, continuation);
        this.f21617i = hVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f21617i, continuation);
        eVar.f21616h = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21615e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f21616h;
            h hVar = this.f21617i;
            b1 b1Var = new b1(hVar, producerScope);
            try {
                hVar.f21629e.getContentResolver().registerContentObserver(h.f21628o, true, b1Var);
            } catch (SecurityException unused) {
                LogTagBuildersKt.errorInfo(hVar, "HandOff observer register fail");
            }
            i1.a aVar = new i1.a(20, hVar, b1Var);
            this.f21615e = 1;
            if (ProduceKt.awaitClose(producerScope, aVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
