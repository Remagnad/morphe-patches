package hc;

import android.view.View;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class t1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13496e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u1 f13497h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f13498i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t1(u1 u1Var, View view, Continuation continuation) {
        super(2, continuation);
        this.f13497h = u1Var;
        this.f13498i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t1(this.f13497h, this.f13498i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13496e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f13497h.f13507j, "UpdatePanelWindow");
            if (event != null) {
                PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.MORETASKS, this.f13498i, PanelState.CLOSE, null, 8, null);
                this.f13496e = 1;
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
