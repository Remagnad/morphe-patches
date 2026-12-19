package u4;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class j1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23608e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q f23609h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j1(q qVar, Continuation continuation) {
        super(2, continuation);
        this.f23609h = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j1(this.f23609h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23608e;
        if (i6 == 0) {
            uh.a.l0(obj);
            q qVar = this.f23609h;
            ((n) qVar).f().clearAll("WriteDefaultLayoutXmlMethod");
            q8.g gVar = ((n) qVar).f23625i;
            this.f23608e = 1;
            if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVar, 0, this, 1, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
