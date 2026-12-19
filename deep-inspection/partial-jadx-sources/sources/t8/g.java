package t8;

import com.honeyspace.core.repository.e1;
import com.honeyspace.core.repository.t2;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22822e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22823h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f22824i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f22825j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(int i6, u uVar, Continuation continuation, boolean z2) {
        super(2, continuation);
        this.f22823h = uVar;
        this.f22824i = z2;
        this.f22825j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f22825j, this.f22823h, continuation, this.f22824i);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22822e;
        int i10 = this.f22825j;
        boolean z2 = this.f22824i;
        u uVar = this.f22823h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        e1 e1VarA0 = uVar.a0();
        OverviewEvent.NotifyPayInfo notifyPayInfo = new OverviewEvent.NotifyPayInfo(z2, i10);
        this.f22822e = 1;
        if (e1VarA0.invokeEvent(notifyPayInfo, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        t2 t2VarZ = uVar.Z();
        TaskbarEvent.NotifyPayInfo notifyPayInfo2 = new TaskbarEvent.NotifyPayInfo(z2, i10);
        this.f22822e = 2;
        if (t2VarZ.a(notifyPayInfo2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
