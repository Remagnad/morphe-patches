package ta;

import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23011e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ScreenGridViewModel f23012h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f23013i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(ScreenGridViewModel screenGridViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f23012h = screenGridViewModel;
        this.f23013i = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f23012h, this.f23013i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23011e;
        ScreenGridViewModel screenGridViewModel = this.f23012h;
        if (i6 == 0) {
            uh.a.l0(obj);
            BuildersKt__BuildersKt.runBlocking$default(null, new q(screenGridViewModel, this.f23013i, null), 1, null);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(screenGridViewModel.f6744h, "UpdateApplistGrid");
            if (event != null) {
                this.f23011e = 1;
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
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(screenGridViewModel.f6745i, AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        return mm.n.f17980a;
    }
}
