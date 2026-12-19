package ba;

import androidx.fragment.app.y;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.search.ui.honeypot.presentation.privacy.SearchPrivacyPermissionActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3667e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchPrivacyPermissionActivity f3668h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(SearchPrivacyPermissionActivity searchPrivacyPermissionActivity, Continuation continuation) {
        super(2, continuation);
        this.f3668h = searchPrivacyPermissionActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f3668h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f3667e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SearchPrivacyPermissionActivity searchPrivacyPermissionActivity = this.f3668h;
            GlobalSettingsDataSource globalSettingsDataSource = searchPrivacyPermissionActivity.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            StateFlow stateFlow = globalSettingsDataSource.get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_GLOBAL_SETTING_PORTRAIT_MODE());
            f fVar = new f(0, searchPrivacyPermissionActivity);
            this.f3667e = 1;
            if (stateFlow.collect(fVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
