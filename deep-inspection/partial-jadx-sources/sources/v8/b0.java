package v8;

import android.os.UserHandle;
import com.honeyspace.sdk.UserHandleWrapper;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24246e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f24247h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ UserHandle f24248i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(i0 i0Var, UserHandle userHandle, Continuation continuation) {
        super(1, continuation);
        this.f24247h = i0Var;
        this.f24248i = userHandle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new b0(this.f24247h, this.f24248i, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((b0) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24246e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.o oVarS = this.f24247h.f24301h.s();
            int identifier = UserHandleWrapper.INSTANCE.getIdentifier(this.f24248i);
            this.f24246e = 1;
            oVarS.getClass();
            if (gi.k.w(oVarS.f24877a, new ui.d(identifier, 2, oVarS), this) == coroutine_suspended) {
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
