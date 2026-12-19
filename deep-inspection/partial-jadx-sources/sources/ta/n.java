package ta;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23000e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ScreenGridViewModel f23001h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(ScreenGridViewModel screenGridViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23001h = screenGridViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f23001h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23000e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f23001h.f6744h, "UpdateApplistGrid");
            if (event != null) {
                this.f23000e = 1;
                if (event.emit(SharedDataConstants.CANCEL_GRID_CHANGE, this) == coroutine_suspended) {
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
