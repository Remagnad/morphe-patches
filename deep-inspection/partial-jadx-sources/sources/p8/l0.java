package p8;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19810e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19811h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u0 f19812i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(u0 u0Var, PreferenceDataSource preferenceDataSource, Continuation continuation) {
        super(2, continuation);
        this.f19811h = preferenceDataSource;
        this.f19812i = u0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l0(this.f19812i, this.f19811h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19810e;
        PreferenceDataSource preferenceDataSource = this.f19811h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        if (preferenceDataSource.getHomeUp().getFinderAccess().getValue().getShowNotification()) {
            CommonSettingsDataSource commonSettingsDataSourceF = this.f19812i.f();
            this.f19810e = 1;
            if (commonSettingsDataSourceF.save(CommonSettingsDataSource.Constants.KEY_NOTIFICATION_PANEL_SETTING, true, (Continuation<? super mm.n>) this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        HomeUpDataSource homeUp = preferenceDataSource.getHomeUp();
        HomeUpDataSource.FinderAccessData finderAccessData = new HomeUpDataSource.FinderAccessData(false, false, false, 7, null);
        this.f19810e = 2;
        if (homeUp.save(finderAccessData, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
