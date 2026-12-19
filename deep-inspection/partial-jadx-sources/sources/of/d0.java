package of;

import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AccessibilityMoveItemData;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19003e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f0 f19004h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f19005i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(f0 f0Var, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f19004h = f0Var;
        this.f19005i = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d0(this.f19004h, this.f19005i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        MutableSharedFlow event;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19003e;
        if (i6 == 0) {
            uh.a.l0(obj);
            f0 f0Var = this.f19004h;
            HoneySharedData honeySharedData = f0Var.f19036l;
            if (honeySharedData != null && (event = HoneySharedDataKt.getEvent(honeySharedData, "AccessibilityMoveItem")) != null) {
                AccessibilityMoveItemData accessibilityMoveItemData = new AccessibilityMoveItemData(this.f19005i, MoveItemFrom.WORKSPACE, f0Var.f19031e);
                this.f19003e = 1;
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
