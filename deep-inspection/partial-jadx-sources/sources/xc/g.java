package xc;

import androidx.fragment.app.y;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25411e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25412h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(RecentscreenViewModel recentscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f25412h = recentscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f25412h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25411e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            RecentscreenViewModel recentscreenViewModel = this.f25412h;
            MutableSharedFlow mutableSharedFlow = ((rc.h) recentscreenViewModel.f7068h).f21633k;
            a aVar = new a(recentscreenViewModel, i10);
            this.f25411e = 1;
            if (mutableSharedFlow.collect(aVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
