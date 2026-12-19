package p8;

import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.sec.android.app.launcher.plugins.apptray.BackgroundDimControlPlugin;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19852e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Boolean f19853h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ BackgroundDimControlPlugin f19854i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ w f19855j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(Boolean bool, BackgroundDimControlPlugin backgroundDimControlPlugin, w wVar, Continuation continuation) {
        super(2, continuation);
        this.f19853h = bool;
        this.f19854i = backgroundDimControlPlugin;
        this.f19855j = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f19853h, this.f19854i, this.f19855j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19852e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Boolean bool = this.f19853h;
            gi.k.l(bool, PerformancePolicy.ENABLED);
            boolean zBooleanValue = bool.booleanValue();
            BackgroundDimControlPlugin backgroundDimControlPlugin = this.f19854i;
            HomeUpDataSource.BackgroundDimData backgroundDimData = new HomeUpDataSource.BackgroundDimData(zBooleanValue, backgroundDimControlPlugin.getDimColorFromHomeUp(), backgroundDimControlPlugin.getDimTransparencyFromHomeUp());
            HomeUpDataSource homeUp = this.f19855j.c().getHomeUp();
            this.f19852e = 1;
            if (homeUp.save(backgroundDimData, this) == coroutine_suspended) {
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
