package jc;

import android.view.View;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15337e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15338h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f15339i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(HotseatViewModel hotseatViewModel, View view, Continuation continuation) {
        super(2, continuation);
        this.f15338h = hotseatViewModel;
        this.f15339i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f15338h, this.f15339i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15337e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f15338h.f7014v, "UpdatePanelWindow");
            if (event != null) {
                PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.PREVIEW_WINDOW, this.f15339i, PanelState.CLOSE, null, 8, null);
                this.f15337e = 1;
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
