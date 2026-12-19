package ra;

import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.SettingsKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21551e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g0 f21552h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(g0 g0Var, Continuation continuation) {
        super(2, continuation);
        this.f21552h = g0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f21552h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21551e;
        g0 g0Var = this.f21552h;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(g0Var.f21483e, "StartCleanUp");
            if (event != null) {
                Integer numBoxInt = Boxing.boxInt(1);
                this.f21551e = 1;
                if (event.emit(numBoxInt, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        ta.d dVarF = g0Var.f();
        SettingsKey settingsKey = ta.d.f22951e;
        dVarF.b(SALogging.Constants.Screen.APPS_CLEAN_UP_PAGES, SALogging.Constants.Event.CANCEL_CLEAN_UP, "");
        return mm.n.f17980a;
    }
}
