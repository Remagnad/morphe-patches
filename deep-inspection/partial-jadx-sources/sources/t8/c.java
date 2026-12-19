package t8;

import com.honeyspace.core.repository.t2;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22808e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22809h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f22810i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f22811j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f22812k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f22813l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(u uVar, int i6, int i10, int i11, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f22809h = uVar;
        this.f22810i = i6;
        this.f22811j = i10;
        this.f22812k = i11;
        this.f22813l = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f22809h, this.f22810i, this.f22811j, this.f22812k, this.f22813l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22808e;
        if (i6 == 0) {
            uh.a.l0(obj);
            t2 t2VarZ = this.f22809h.Z();
            TaskbarEvent.Disable disable = new TaskbarEvent.Disable(this.f22810i, this.f22811j, this.f22812k, this.f22813l);
            this.f22808e = 1;
            if (t2VarZ.a(disable, this) == coroutine_suspended) {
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
