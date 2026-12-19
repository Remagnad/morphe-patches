package ra;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AccessibilityMoveItemData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21566e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g0 f21567h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(g0 g0Var, Continuation continuation) {
        super(2, continuation);
        this.f21567h = g0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y(this.f21567h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21566e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f21567h.f21483e, "AccessibilityMoveItem");
            if (event != null) {
                AccessibilityMoveItemData accessibilityMoveItemData = new AccessibilityMoveItemData(false, null, null, 6, null);
                this.f21566e = 1;
                if (event.emit(accessibilityMoveItemData, this) == coroutine_suspended) {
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
