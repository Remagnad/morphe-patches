package le;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import sf.g;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16877e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f16878h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(c cVar, Continuation continuation) {
        super(2, continuation);
        this.f16878h = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f16878h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16877e;
        if (i6 == 0) {
            uh.a.l0(obj);
            c cVar = this.f16878h;
            LogTagBuildersKt.info(cVar, "taskSwiping = true");
            g gVar = cVar.f16886q;
            Boolean boolBoxBoolean = Boxing.boxBoolean(true);
            this.f16877e = 1;
            if (gVar.emit(boolBoxBoolean, this) == coroutine_suspended) {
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
