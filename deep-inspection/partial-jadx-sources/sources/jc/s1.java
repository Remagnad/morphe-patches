package jc;

import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class s1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15399e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15400h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PanelState f15401i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s1(RunningTaskViewModel runningTaskViewModel, PanelState panelState, Continuation continuation) {
        super(2, continuation);
        this.f15400h = runningTaskViewModel;
        this.f15401i = panelState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s1(this.f15400h, this.f15401i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15399e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f15400h.f7027k, "UpdatePanelWindow");
            if (event != null) {
                PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.MORETASKS, null, this.f15401i, null, 8, null);
                this.f15399e = 1;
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
