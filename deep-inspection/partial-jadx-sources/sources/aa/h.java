package aa;

import androidx.fragment.app.y;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f283e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ InputViewModel f284h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(InputViewModel inputViewModel, Continuation continuation) {
        super(2, continuation);
        this.f284h = inputViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f284h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f283e;
        if (i6 == 0) {
            uh.a.l0(obj);
            InputViewModel inputViewModel = this.f284h;
            MutableSharedFlow mutableSharedFlow = inputViewModel.f6347i.f18701i;
            q4.e eVar = new q4.e(11, inputViewModel);
            this.f283e = 1;
            if (mutableSharedFlow.collect(eVar, this) == coroutine_suspended) {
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
