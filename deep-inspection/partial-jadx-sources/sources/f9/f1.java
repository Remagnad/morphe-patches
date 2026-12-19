package f9;

import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes.dex */
public final class f1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10526e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p1 f10527h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(p1 p1Var, Continuation continuation) {
        super(2, continuation);
        this.f10527h = p1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f1(this.f10527h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        PackageSource packageSource;
        Flow<PackageOperation> packageUpdateEvent;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10526e;
        if (i6 == 0) {
            uh.a.l0(obj);
            p1 p1Var = this.f10527h;
            HoneySystemSource honeySystemSource = p1Var.honeySystemSource;
            if (honeySystemSource != null && (packageSource = honeySystemSource.getPackageSource()) != null && (packageUpdateEvent = packageSource.getPackageUpdateEvent()) != null) {
                e1 e1Var = new e1(p1Var);
                this.f10526e = 1;
                if (packageUpdateEvent.collect(e1Var, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
