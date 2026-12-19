package ta;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22956e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppscreenViewModel f22957h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AddToHomeSharedEventData f22958i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(AppscreenViewModel appscreenViewModel, AddToHomeSharedEventData addToHomeSharedEventData, Continuation continuation) {
        super(2, continuation);
        this.f22957h = appscreenViewModel;
        this.f22958i = addToHomeSharedEventData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f22957h, this.f22958i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22956e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f22957h.f6726i, "AddToHome");
            if (event != null) {
                this.f22956e = 1;
                if (event.emit(this.f22958i, this) == coroutine_suspended) {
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
