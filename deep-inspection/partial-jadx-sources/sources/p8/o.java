package p8;

import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.sec.android.app.launcher.plugins.home.BlurSettingPlugin;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19839e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Boolean f19840h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ BlurSettingPlugin f19841i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ w f19842j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(Boolean bool, BlurSettingPlugin blurSettingPlugin, w wVar, Continuation continuation) {
        super(2, continuation);
        this.f19840h = bool;
        this.f19841i = blurSettingPlugin;
        this.f19842j = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f19840h, this.f19841i, this.f19842j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19839e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Boolean bool = this.f19840h;
            gi.k.l(bool, PerformancePolicy.ENABLED);
            boolean zBooleanValue = bool.booleanValue();
            BlurSettingPlugin blurSettingPlugin = this.f19841i;
            HomeUpDataSource.BackgroundBlurData backgroundBlurData = new HomeUpDataSource.BackgroundBlurData(zBooleanValue, blurSettingPlugin.getBlurSettingScaleFactor(), blurSettingPlugin.isRemoveAllBlurEnabledFromHomeUp());
            HomeUpDataSource homeUp = this.f19842j.c().getHomeUp();
            this.f19839e = 1;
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
