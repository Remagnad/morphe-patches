package ac;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f357e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HomeGridViewModel f358h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(HomeGridViewModel homeGridViewModel, Continuation continuation) {
        super(2, continuation);
        this.f358h = homeGridViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f358h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f357e;
        HomeGridViewModel homeGridViewModel = this.f358h;
        if (i6 == 0) {
            uh.a.l0(obj);
            BuildersKt__BuildersKt.runBlocking$default(null, new c(homeGridViewModel, null), 1, null);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(homeGridViewModel.f6923h, "UpdateHomeGrid");
            if (event != null) {
                this.f357e = 1;
                if (event.emit(SharedDataConstants.SAVE_GRID_CHANGE, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(homeGridViewModel.f6925j, HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        return n.f17980a;
    }
}
