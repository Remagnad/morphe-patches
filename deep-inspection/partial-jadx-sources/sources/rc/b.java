package rc;

import androidx.fragment.app.y;
import com.honeyspace.recents.OverviewEventHandler;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21606e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OverviewEventHandler f21607h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h f21608i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(OverviewEventHandler overviewEventHandler, h hVar, Continuation continuation) {
        super(2, continuation);
        this.f21607h = overviewEventHandler;
        this.f21608i = hVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f21607h, this.f21608i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21606e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<Integer> fgsNumber = this.f21607h.getFgsNumber();
            a aVar = new a(this.f21608i, 0);
            this.f21606e = 1;
            if (fgsNumber.collect(aVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
