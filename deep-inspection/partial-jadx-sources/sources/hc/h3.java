package hc;

import com.honeyspace.sdk.HoneySharedDataKt;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class h3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13324e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f13325h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k3 f13326i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f13327j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h3(List list, k3 k3Var, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f13325h = list;
        this.f13326i = k3Var;
        this.f13327j = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h3(this.f13325h, this.f13326i, this.f13327j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h3) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x007f  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        MutableSharedFlow event;
        MutableStateFlow state;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13324e;
        k3 k3Var = this.f13326i;
        List list = this.f13325h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            state = HoneySharedDataKt.getState(k3Var.f13371m, "RunningCount");
            if (state != null) {
                state.setValue(Boxing.boxInt(list.size()));
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        if (list.size() == 1 && (event = HoneySharedDataKt.getEvent(k3Var.f13371m, "UpdateDividerVisibility")) != null) {
            Boolean boolBoxBoolean = Boxing.boxBoolean(true);
            this.f13324e = 1;
            if (event.emit(boolBoxBoolean, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        MutableStateFlow state2 = HoneySharedDataKt.getState(k3Var.f13371m, "RunningCount");
        boolean z2 = false;
        if (state2 != null && ((Number) state2.getValue()).intValue() == list.size()) {
            z2 = true;
        }
        if (!z2) {
            if (this.f13327j && (!list.isEmpty())) {
                this.f13324e = 2;
                if (DelayKt.delay(800L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            state = HoneySharedDataKt.getState(k3Var.f13371m, "RunningCount");
            if (state != null) {
                state.setValue(Boxing.boxInt(list.size()));
            }
        }
        return mm.n.f17980a;
    }
}
