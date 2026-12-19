package ac;

import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f386e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HomescreenViewModel f387h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(HomescreenViewModel homescreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f387h = homescreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f387h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f386e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f386e = 1;
            if (DelayKt.delay(200L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        HoneyScreenManager honeyScreenManager = this.f387h.f6939i;
        honeyScreenManager.gotoScreen(honeyScreenManager.getPreviousState());
        return n.f17980a;
    }
}
