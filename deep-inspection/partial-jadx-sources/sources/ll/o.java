package ll;

import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import javax.inject.Provider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17301e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17302h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(TouchInteractionService touchInteractionService, Continuation continuation) {
        super(2, continuation);
        this.f17302h = touchInteractionService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f17302h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17301e;
        TouchInteractionService touchInteractionService = this.f17302h;
        if (i6 == 0) {
            uh.a.l0(obj);
            StateFlow<Boolean> userUnlocked = touchInteractionService.d().getUserUnlocked();
            n nVar = new n(null);
            this.f17301e = 1;
            if (FlowKt.first(userUnlocked, nVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        Provider<RoleComponentObserver> provider = touchInteractionService.roleComponentObserverProvider;
        if (provider != null) {
            provider.get().registerUpdateRoleComponentsListener(new com.android.systemui.shared.condition.d(9, touchInteractionService));
            return mm.n.f17980a;
        }
        gi.k.Z("roleComponentObserverProvider");
        throw null;
    }
}
