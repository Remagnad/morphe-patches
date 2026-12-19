package h8;

import com.honeyspace.sdk.database.HoneySpaceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12832e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g3 f12833h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f3(g3 g3Var, Continuation continuation) {
        super(2, continuation);
        this.f12833h = g3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f3(this.f12833h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f3) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12832e;
        if (i6 == 0) {
            uh.a.l0(obj);
            g3 g3Var = this.f12833h;
            HoneySpaceDataSource honeySpaceDataSource = g3Var.honeySpaceDataSource;
            if (honeySpaceDataSource == null) {
                gi.k.Z("honeySpaceDataSource");
                throw null;
            }
            String name = g3Var.f12835e.getName();
            this.f12832e = 1;
            obj = honeySpaceDataSource.get(name, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return obj;
    }
}
