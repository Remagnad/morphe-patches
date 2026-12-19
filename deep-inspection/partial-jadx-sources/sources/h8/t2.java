package h8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class t2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12862e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f12863h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ y2 f12864i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t2(y2 y2Var, Continuation continuation) {
        super(2, continuation);
        this.f12864i = y2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t2 t2Var = new t2(this.f12864i, continuation);
        t2Var.f12863h = obj;
        return t2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t2) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12862e;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.f12863h;
            y2 y2Var = this.f12864i;
            LogTagBuildersKt.info(y2Var, "packageUpdateEvent - " + packageOperation);
            if (packageOperation instanceof PackageOperation.Changed) {
                String packageName = ((PackageOperation.Changed) packageOperation).getPackageName();
                this.f12862e = 1;
                if (y2.b(y2Var, packageName, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (packageOperation instanceof PackageOperation.Removed) {
                String packageName2 = ((PackageOperation.Removed) packageOperation).getPackageName();
                this.f12862e = 2;
                if (y2.b(y2Var, packageName2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1 && i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
