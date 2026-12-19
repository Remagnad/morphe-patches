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
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22861e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22862h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f22863i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(u uVar, long j10, Continuation continuation) {
        super(2, continuation);
        this.f22862h = uVar;
        this.f22863i = j10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f22862h, this.f22863i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22861e;
        long j10 = this.f22863i;
        u uVar = this.f22862h;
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
        OverviewEvent.SystemUiStateChanged systemUiStateChanged = new OverviewEvent.SystemUiStateChanged(j10);
        this.f22861e = 1;
        if (e1VarA0.invokeEvent(systemUiStateChanged, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        t2 t2VarZ = uVar.Z();
        TaskbarEvent.SystemUiStateChanged systemUiStateChanged2 = new TaskbarEvent.SystemUiStateChanged(j10);
        this.f22861e = 2;
        if (t2VarZ.a(systemUiStateChanged2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
