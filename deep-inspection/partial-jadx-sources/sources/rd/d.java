package rd;

import android.content.ComponentName;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21643e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SuggestedAppsViewModel f21644h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppItem f21645i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(SuggestedAppsViewModel suggestedAppsViewModel, AppItem appItem, Continuation continuation) {
        super(2, continuation);
        this.f21644h = suggestedAppsViewModel;
        this.f21645i = appItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f21644h, this.f21645i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21643e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f21644h.f7158k, "PredictionSuggestedAppsLaunch");
            if (event != null) {
                ComponentName componentName = this.f21645i.getComponent().getComponentName();
                this.f21643e = 1;
                if (event.emit(componentName, this) == coroutine_suspended) {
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
