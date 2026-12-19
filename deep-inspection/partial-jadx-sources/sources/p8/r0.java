package p8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class r0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19861e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u0 f19862h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19863i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(u0 u0Var, PreferenceDataSource preferenceDataSource, Continuation continuation) {
        super(2, continuation);
        this.f19862h = u0Var;
        this.f19863i = preferenceDataSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r0(this.f19862h, this.f19863i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19861e;
        if (i6 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this.f19862h, "restore hotseatCount=" + this.f19863i.getHomeUp().getDeviceDefaultHotseatCount());
            PreferenceDataSource preferenceDataSource = this.f19863i;
            Integer numBoxInt = Boxing.boxInt(preferenceDataSource.getHomeUp().getDeviceDefaultHotseatCount());
            this.f19861e = 1;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_WORKSPACE_HOTSEAT_COUNT, numBoxInt, null, this, 4, null) == coroutine_suspended) {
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
