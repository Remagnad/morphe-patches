package hc;

import android.view.View;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.entity.HoneyPot;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class x2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13558e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k3 f13559h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f13560i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HoneyPot f13561j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x2(k3 k3Var, View view, HoneyPot honeyPot, Continuation continuation) {
        super(2, continuation);
        this.f13559h = k3Var;
        this.f13560i = view;
        this.f13561j = honeyPot;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x2(this.f13559h, this.f13560i, this.f13561j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13558e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f13559h.f13371m, "UpdatePanelWindow");
            if (event != null) {
                PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.MORETASKS, this.f13560i, PanelState.UPDATE_POSITION, this.f13561j);
                this.f13558e = 1;
                if (event.emit(panelStateInfo, this) == coroutine_suspended) {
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
