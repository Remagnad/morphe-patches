package p8;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19825e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f19826h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u0 f19827i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.v f19828j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ PreferenceDataSource f19829k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f19830l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(boolean z2, u0 u0Var, kotlin.jvm.internal.v vVar, PreferenceDataSource preferenceDataSource, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f19826h = z2;
        this.f19827i = u0Var;
        this.f19828j = vVar;
        this.f19829k = preferenceDataSource;
        this.f19830l = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m0(this.f19826h, this.f19827i, this.f19828j, this.f19829k, this.f19830l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19825e;
        boolean z2 = this.f19826h;
        kotlin.jvm.internal.v vVar = this.f19828j;
        if (i6 != 0) {
            if (i6 == 1 || i6 == 2) {
                uh.a.l0(obj);
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        u0 u0Var = this.f19827i;
        if (z2) {
            if (u0Var.f().getShowNotificationPanel().getValue().booleanValue()) {
                vVar.f16615e = true;
                CommonSettingsDataSource commonSettingsDataSourceF = u0Var.f();
                this.f19825e = 1;
                if (commonSettingsDataSourceF.save(CommonSettingsDataSource.Constants.KEY_NOTIFICATION_PANEL_SETTING, false, (Continuation<? super mm.n>) this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (vVar.f16615e) {
            vVar.f16615e = false;
            CommonSettingsDataSource commonSettingsDataSourceF2 = u0Var.f();
            this.f19825e = 2;
            if (commonSettingsDataSourceF2.save(CommonSettingsDataSource.Constants.KEY_NOTIFICATION_PANEL_SETTING, true, (Continuation<? super mm.n>) this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        HomeUpDataSource homeUp = this.f19829k.getHomeUp();
        HomeUpDataSource.FinderAccessData finderAccessData = new HomeUpDataSource.FinderAccessData(z2, this.f19830l, vVar.f16615e);
        this.f19825e = 3;
        if (homeUp.save(finderAccessData, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
