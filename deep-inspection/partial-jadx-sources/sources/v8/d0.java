package v8;

import android.os.UserHandle;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24258e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f24259h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f24260i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ UserHandle f24261j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(i0 i0Var, String str, UserHandle userHandle, Continuation continuation) {
        super(1, continuation);
        this.f24259h = i0Var;
        this.f24260i = str;
        this.f24261j = userHandle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new d0(this.f24259h, this.f24260i, this.f24261j, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((d0) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24258e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.o oVarS = this.f24259h.f24301h.s();
            int iSemGetIdentifier = this.f24261j.semGetIdentifier();
            this.f24258e = 1;
            if (oVarS.b(iSemGetIdentifier, this.f24260i, this) == coroutine_suspended) {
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
