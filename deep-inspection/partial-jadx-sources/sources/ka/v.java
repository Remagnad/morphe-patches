package ka;

import android.content.Context;
import android.view.View;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.util.EditLockPopup;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16377e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f16378h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistCellLayout f16379i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f16380j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(ApplistCellLayout applistCellLayout, int i6, Continuation continuation) {
        super(2, continuation);
        this.f16379i = applistCellLayout;
        this.f16380j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v vVar = new v(this.f16379i, this.f16380j, continuation);
        vVar.f16378h = obj;
        return vVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16377e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f16378h;
            this.f16378h = coroutineScope2;
            this.f16377e = 1;
            if (DelayKt.delay(1000L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f16378h;
            uh.a.l0(obj);
        }
        boolean zIsActive = CoroutineScopeKt.isActive(coroutineScope);
        mm.n nVar = mm.n.f17980a;
        if (zIsActive) {
            ApplistCellLayout applistCellLayout = this.f16379i;
            applistCellLayout.f6597q = null;
            CommonSettingsDataSource commonSettingsDataSource = applistCellLayout.f6589i;
            if (commonSettingsDataSource == null) {
                gi.k.Z("commonSettingsDataSource");
                throw null;
            }
            if (commonSettingsDataSource.getWorkspaceLock().getValue().booleanValue()) {
                EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
                Context context = applistCellLayout.getContext();
                gi.k.l(context, "context");
                View rootView = applistCellLayout.getRootView();
                gi.k.l(rootView, "rootView");
                EditLockPopup.createAndShow$default(editLockPopup, context, rootView, true, null, 8, null);
                return nVar;
            }
            ApplistViewModel applistViewModel = applistCellLayout.f6588h;
            if (applistViewModel == null) {
                gi.k.Z("viewModel");
                throw null;
            }
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(applistViewModel.f6671n, HomeScreen.Drag.INSTANCE, 0.0f, true, false, false, false, false, 150L, 0.0f, 314, null);
            SALogging.insertEventLog$default(applistViewModel.M(), applistViewModel.f6648e, SALogging.Constants.Screen.APPS_SELECT_MODE, SALogging.Constants.Event.APPS_ADD_TO_HOME_LONG_PRESS, this.f16380j, null, null, 48, null);
        }
        return nVar;
    }
}
