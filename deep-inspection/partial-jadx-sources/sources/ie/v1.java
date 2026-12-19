package ie;

import android.animation.ValueAnimator;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class v1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ValueAnimator f14507e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskView f14508h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v1(ValueAnimator valueAnimator, TaskView taskView, Continuation continuation) {
        super(2, continuation);
        this.f14507e = valueAnimator;
        this.f14508h = taskView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v1(this.f14507e, this.f14508h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v1 v1Var = (v1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        v1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Object animatedValue = this.f14507e.getAnimatedValue();
        gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        TaskView taskView = this.f14508h;
        f recentsView = taskView.getRecentsView();
        if (recentsView != null) {
            recentsView.b(fFloatValue);
        }
        TaskViewModel viewModel = taskView.getViewModel();
        if (viewModel != null) {
            viewModel.c(fFloatValue);
        }
        return mm.n.f17980a;
    }
}
