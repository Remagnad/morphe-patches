package ya;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.HideAppsSharedEventData;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f26002e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsPickerViewModel f26003h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HideAppsSharedEventData f26004i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(AppsPickerViewModel appsPickerViewModel, HideAppsSharedEventData hideAppsSharedEventData, Continuation continuation) {
        super(2, continuation);
        this.f26003h = appsPickerViewModel;
        this.f26004i = hideAppsSharedEventData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f26003h, this.f26004i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f26002e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f26003h.f6766i, "HideApps");
            if (event != null) {
                this.f26002e = 1;
                if (event.emit(this.f26004i, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
