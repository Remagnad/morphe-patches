package ta;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23002e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ScreenGridViewModel f23003h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f23004i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(ScreenGridViewModel screenGridViewModel, String str, Continuation continuation) {
        super(2, continuation);
        this.f23003h = screenGridViewModel;
        this.f23004i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f23003h, this.f23004i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23002e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f23003h.f6744h, "UpdateApplistGrid");
            if (event != null) {
                this.f23002e = 1;
                if (event.emit(this.f23004i, this) == coroutine_suspended) {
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
