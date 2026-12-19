package hl;

import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.fragment.app.y;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentVersion;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.SystemUIControlUtils;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import gi.k;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import xa.l;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13939e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppPickerActivity f13940h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HoneySpaceManager f13941i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Bundle f13942j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(AppPickerActivity appPickerActivity, HoneySpaceManager honeySpaceManager, Bundle bundle, Continuation continuation) {
        super(2, continuation);
        this.f13940h = appPickerActivity;
        this.f13941i = honeySpaceManager;
        this.f13942j = bundle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f13940h, this.f13941i, this.f13942j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13939e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            ItemGroupData itemGroupData = new ItemGroupData(-104, HoneyType.APPS_PICKER.getType(), -104, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null);
            HoneySpaceManager honeySpaceManager = this.f13941i;
            AppPickerActivity appPickerActivity = this.f13940h;
            Honey honeyCreateAloneHoney = honeySpaceManager.createAloneHoney(appPickerActivity, itemGroupData);
            appPickerActivity.f8134k = honeyCreateAloneHoney;
            if (this.f13942j != null) {
                l lVar = honeyCreateAloneHoney instanceof l ? (l) honeyCreateAloneHoney : null;
                if (lVar != null) {
                    LinkedHashMap linkedHashMap = lVar.f25281o;
                    linkedHashMap.putAll(lVar.c().f6775r);
                    if (!linkedHashMap.isEmpty()) {
                        lVar.c().f6775r.clear();
                    }
                }
                if (lVar != null) {
                    lVar.f25286t = lVar.c().f6776s;
                    lVar.f25287u = lVar.c().f6777t;
                }
            }
            Honey honey = appPickerActivity.f8134k;
            if (honey != null) {
                View view = honey.getView();
                LogTagBuildersKt.info(appPickerActivity, "honey : " + honey);
                FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
                int dimensionPixelSize = appPickerActivity.getResources().getDimensionPixelSize(R.dimen.apps_picker_landscape_side_padding);
                if (appPickerActivity.getResources().getConfiguration().orientation == 2) {
                    SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
                    Window window = appPickerActivity.getWindow();
                    k.l(window, "window");
                    systemUIControlUtils.hideStatusBar(window);
                    if (ModelFeature.Companion.isTabletModel()) {
                        view.setPadding(appPickerActivity.getResources().getDimensionPixelSize(R.dimen.apps_picker_landscape_side_padding_tablet), 0, 0, 0);
                    } else {
                        view.setPadding(dimensionPixelSize, 0, dimensionPixelSize, 0);
                    }
                } else {
                    SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
                    Window window2 = appPickerActivity.getWindow();
                    k.l(window2, "window");
                    systemUIControlUtils2.showStatusBar(window2);
                    if (view != null) {
                        view.setPadding(0, 0, 0, 0);
                    }
                }
                View decorView = appPickerActivity.getWindow().getDecorView();
                k.l(decorView, "window.decorView");
                ViewExtensionKt.addView(decorView, view, layoutParams);
                View decorView2 = appPickerActivity.getWindow().getDecorView();
                k.k(decorView2, "null cannot be cast to non-null type android.view.ViewGroup");
                ((ViewGroup) decorView2).setOnApplyWindowInsetsListener(new x4.e(appPickerActivity, i10));
            }
            HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = appPickerActivity.componentManager;
            if (honeyGeneratedComponentManager == null) {
                k.Z("componentManager");
                throw null;
            }
            HoneySpaceComponentVersion value = honeyGeneratedComponentManager.getVersionState().getValue();
            HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager2 = appPickerActivity.componentManager;
            if (honeyGeneratedComponentManager2 == null) {
                k.Z("componentManager");
                throw null;
            }
            StateFlow<HoneySpaceComponentVersion> versionState = honeyGeneratedComponentManager2.getVersionState();
            k2.d dVar = new k2.d(11, value, appPickerActivity);
            this.f13939e = 1;
            if (versionState.collect(dVar, this) == coroutine_suspended) {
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
