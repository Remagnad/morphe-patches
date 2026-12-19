package p8;

import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.source.HomeUpDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19873e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Boolean f19874h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ w f19875i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(Boolean bool, w wVar, Continuation continuation) {
        super(2, continuation);
        this.f19874h = bool;
        this.f19875i = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f19874h, this.f19875i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19873e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Boolean bool = this.f19874h;
            gi.k.l(bool, PerformancePolicy.ENABLED);
            HomeUpDataSource.PageLoopingData pageLoopingData = new HomeUpDataSource.PageLoopingData(bool.booleanValue());
            HomeUpDataSource homeUp = this.f19875i.c().getHomeUp();
            this.f19873e = 1;
            if (homeUp.save(pageLoopingData, this) == coroutine_suspended) {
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
