package nb;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18151e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kb.a f18152h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f18153i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(kb.a aVar, l lVar, Continuation continuation) {
        super(2, continuation);
        this.f18152h = aVar;
        this.f18153i = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f18152h, this.f18153i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18151e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f18151e = 1;
            if (DelayKt.delay(600L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        kb.a aVar = this.f18152h;
        if (aVar.f16434e.getItemAnimator() == null) {
            l lVar = this.f18153i;
            LogTagBuildersKt.info(lVar, "Restore Item Animator");
            aVar.f16434e.setItemAnimator(lVar.f18165n);
        }
        return n.f17980a;
    }
}
