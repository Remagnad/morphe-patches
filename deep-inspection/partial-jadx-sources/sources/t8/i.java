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
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22830e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22831h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(u uVar, Continuation continuation) {
        super(2, continuation);
        this.f22831h = uVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f22831h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22830e;
        u uVar = this.f22831h;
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
        OverviewEvent.Initialized initialized = OverviewEvent.Initialized.INSTANCE;
        this.f22830e = 1;
        if (e1VarA0.invokeEvent(initialized, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        t2 t2VarZ = uVar.Z();
        TaskbarEvent.Initialized initialized2 = TaskbarEvent.Initialized.INSTANCE;
        this.f22830e = 2;
        if (t2VarZ.a(initialized2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
