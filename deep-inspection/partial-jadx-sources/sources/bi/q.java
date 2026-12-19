package bi;

import com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3846e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeletePairAppActivity f3847h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(DeletePairAppActivity deletePairAppActivity, Continuation continuation) {
        super(2, continuation);
        this.f3847h = deletePairAppActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f3847h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f3846e;
        if (i6 == 0) {
            uh.a.l0(obj);
            DeletePairAppActivity deletePairAppActivity = this.f3847h;
            w wVar = deletePairAppActivity.dbHelper;
            if (wVar == null) {
                gi.k.Z("dbHelper");
                throw null;
            }
            int i10 = deletePairAppActivity.f7712n;
            this.f3846e = 1;
            if (wVar.h(i10, this) == coroutine_suspended) {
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
