package ac;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f361e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HomeGridViewModel f362h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ z f363i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(HomeGridViewModel homeGridViewModel, z zVar, Continuation continuation) {
        super(2, continuation);
        this.f362h = homeGridViewModel;
        this.f363i = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f362h, this.f363i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f361e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f362h.f6923h, "UpdateHomeGrid");
            if (event != null) {
                Object obj2 = this.f363i.f16619e;
                this.f361e = 1;
                if (event.emit(obj2, this) == coroutine_suspended) {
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
