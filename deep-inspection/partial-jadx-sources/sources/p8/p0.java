package p8;

import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.home.ExpandableHotseat;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19849e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19850h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ExpandableHotseat f19851i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(PreferenceDataSource preferenceDataSource, ExpandableHotseat expandableHotseat, Continuation continuation) {
        super(2, continuation);
        this.f19850h = preferenceDataSource;
        this.f19851i = expandableHotseat;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p0(this.f19850h, this.f19851i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19849e;
        if (i6 == 0) {
            uh.a.l0(obj);
            PreferenceDataSource preferenceDataSource = this.f19850h;
            Integer numBoxInt = Boxing.boxInt(this.f19851i.getHotseastCount());
            this.f19849e = 1;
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
