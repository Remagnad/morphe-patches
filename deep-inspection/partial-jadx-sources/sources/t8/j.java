package t8;

import com.honeyspace.core.repository.t2;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22832e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22833h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f22834i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(u uVar, float f10, Continuation continuation) {
        super(2, continuation);
        this.f22833h = uVar;
        this.f22834i = f10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f22833h, this.f22834i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22832e;
        if (i6 == 0) {
            uh.a.l0(obj);
            t2 t2VarZ = this.f22833h.Z();
            TaskbarEvent.NavButtonsDarkIntensityChanged navButtonsDarkIntensityChanged = new TaskbarEvent.NavButtonsDarkIntensityChanged(this.f22834i);
            this.f22832e = 1;
            if (t2VarZ.a(navButtonsDarkIntensityChanged, this) == coroutine_suspended) {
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
