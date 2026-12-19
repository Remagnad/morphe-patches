package t8;

import com.honeyspace.core.repository.t2;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22857e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22858h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f22859i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f22860j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(u uVar, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f22858h = uVar;
        this.f22859i = i6;
        this.f22860j = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f22858h, this.f22859i, this.f22860j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22857e;
        if (i6 == 0) {
            uh.a.l0(obj);
            t2 t2VarZ = this.f22858h.Z();
            TaskbarEvent.OnSystemBarAttributesChanged onSystemBarAttributesChanged = new TaskbarEvent.OnSystemBarAttributesChanged(this.f22859i, this.f22860j);
            this.f22857e = 1;
            if (t2VarZ.a(onSystemBarAttributesChanged, this) == coroutine_suspended) {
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
