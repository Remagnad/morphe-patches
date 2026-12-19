package ta;

import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23005e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ScreenGridViewModel f23006h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(ScreenGridViewModel screenGridViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23006h = screenGridViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f23006h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23005e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f23005e = 1;
            if (DelayKt.delay(200L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        HoneyScreenManager honeyScreenManager = this.f23006h.f6745i;
        honeyScreenManager.gotoScreen(honeyScreenManager.getPreviousState());
        return mm.n.f17980a;
    }
}
