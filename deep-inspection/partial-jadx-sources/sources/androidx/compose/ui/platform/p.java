package androidx.compose.ui.platform;

import androidx.lifecycle.LifecycleOwner;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1458e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LifecycleOwner f1459h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WindowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2 f1460i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(LifecycleOwner lifecycleOwner, WindowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2 windowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2, Continuation continuation) {
        super(2, continuation);
        this.f1459h = lifecycleOwner;
        this.f1460i = windowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f1459h, this.f1460i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p pVar = (p) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        pVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f1458e;
        WindowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2 windowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2 = this.f1460i;
        LifecycleOwner lifecycleOwner = this.f1459h;
        try {
            if (i6 == 0) {
                uh.a.l0(obj);
                this.f1458e = 1;
                throw null;
            }
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            lifecycleOwner.getLifecycle().removeObserver(windowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2);
            return mm.n.f17980a;
        } catch (Throwable th2) {
            lifecycleOwner.getLifecycle().removeObserver(windowRecomposer_androidKt$createLifecycleAwareViewTreeRecomposer$2);
            throw th2;
        }
    }
}
