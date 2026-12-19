package t8;

import com.honeyspace.core.repository.e1;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22826e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22827h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f22828i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f22829j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(u uVar, boolean z2, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f22827h = uVar;
        this.f22828i = z2;
        this.f22829j = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f22827h, this.f22828i, this.f22829j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22826e;
        if (i6 == 0) {
            uh.a.l0(obj);
            e1 e1VarA0 = this.f22827h.a0();
            OverviewEvent.AssistantAvailable assistantAvailable = new OverviewEvent.AssistantAvailable(this.f22828i, this.f22829j);
            this.f22826e = 1;
            if (e1VarA0.invokeEvent(assistantAvailable, this) == coroutine_suspended) {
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
