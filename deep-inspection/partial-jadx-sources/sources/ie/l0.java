package ie;

import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14398e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n0 f14399h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RecentStyler.RecentStyleData f14400i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(n0 n0Var, RecentStyler.RecentStyleData recentStyleData, Continuation continuation) {
        super(2, continuation);
        this.f14399h = n0Var;
        this.f14400i = recentStyleData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l0(this.f14399h, this.f14400i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14398e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableStateFlow<Integer> recentsViewPaddingBottom = this.f14399h.getRecentsViewPaddingBottom();
            RecentStyler.RecentStyleData recentStyleData = this.f14400i;
            Integer numBoxInt = Boxing.boxInt((int) (recentStyleData.getWindowBounds().getHeight() - recentStyleData.getTaskViewCoordinate().bottom));
            this.f14398e = 1;
            if (recentsViewPaddingBottom.emit(numBoxInt, this) == coroutine_suspended) {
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
