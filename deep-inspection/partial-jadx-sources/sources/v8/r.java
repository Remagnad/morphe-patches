package v8;

import com.honeyspace.sdk.database.entity.IconData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class r extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24341e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f24342h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ IconData f24343i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(i0 i0Var, IconData iconData, Continuation continuation) {
        super(1, continuation);
        this.f24342h = i0Var;
        this.f24343i = iconData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new r(this.f24342h, this.f24343i, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((r) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24341e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            w8.o oVarS = this.f24342h.f24301h.s();
            this.f24341e = 1;
            oVarS.getClass();
            if (gi.k.w(oVarS.f24877a, new w8.g(i10, oVarS, this.f24343i), this) == coroutine_suspended) {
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
