package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13144e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13145h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f13146i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13146i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r rVar = new r(this.f13146i, continuation);
        rVar.f13145h = obj;
        return rVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13144e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.f13145h;
            i0 i0Var = this.f13146i;
            if (((Boolean) i0Var.f13077m.getValue()).booleanValue() || i0Var.N0()) {
                LogTagBuildersKt.info(i0Var, "initPackageUpdateEvent " + i0Var.N0() + " " + i0Var.d0());
                i0Var.g0().pendingPackageOperation(packageOperation);
                return nVar;
            }
            this.f13144e = 1;
            if (i0Var.y0(packageOperation, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
