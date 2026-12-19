package ma;

import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17612e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17613h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17613h = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g1(this.f17613h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x004d  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17612e;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        this.f17612e = 1;
        if (DelayKt.delay(200L, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        ApplistViewModel applistViewModel = this.f17613h;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(applistViewModel.f6668m, "AppDiscover");
        if (event != null) {
            if (applistViewModel.U()) {
                HoneySpaceInfo honeySpaceInfo = applistViewModel.f6686s;
                z2 = (honeySpaceInfo.isHomeOnlySpace() || honeySpaceInfo.isEasySpace()) ? false : true;
            }
            Boolean boolBoxBoolean = Boxing.boxBoolean(z2);
            this.f17612e = 2;
            if (event.emit(boolBoxBoolean, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
