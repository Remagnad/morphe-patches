package ca;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.search.ui.setting.SearchMainSettingActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4337e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchMainSettingActivity f4338h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(SearchMainSettingActivity searchMainSettingActivity, Continuation continuation) {
        super(2, continuation);
        this.f4338h = searchMainSettingActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f4338h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4337e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SearchMainSettingActivity searchMainSettingActivity = this.f4338h;
            GlobalSettingsDataSource globalSettingsDataSource = searchMainSettingActivity.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            StateFlow stateFlow = globalSettingsDataSource.get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_GLOBAL_SETTING_PORTRAIT_MODE());
            ba.f fVar = new ba.f(2, searchMainSettingActivity);
            this.f4337e = 1;
            if (stateFlow.collect(fVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}
