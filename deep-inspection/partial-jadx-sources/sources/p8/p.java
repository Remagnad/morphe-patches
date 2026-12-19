package p8;

import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.source.HomeUpDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19846e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Boolean f19847h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ w f19848i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(Boolean bool, w wVar, Continuation continuation) {
        super(2, continuation);
        this.f19847h = bool;
        this.f19848i = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f19847h, this.f19848i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19846e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Boolean bool = this.f19847h;
            gi.k.l(bool, PerformancePolicy.ENABLED);
            HomeUpDataSource.BackgroundBlurData backgroundBlurData = new HomeUpDataSource.BackgroundBlurData(bool.booleanValue(), 0.0f, false);
            HomeUpDataSource homeUp = this.f19848i.c().getHomeUp();
            this.f19846e = 1;
            if (homeUp.save(backgroundBlurData, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
