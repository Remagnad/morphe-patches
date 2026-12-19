package com.sec.android.app.launcher.apppicker;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.EditText;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwnerKt;
import c.c;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AppPickerUtils;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.util.SystemUIControlUtils;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import h8.y2;
import hl.a;
import hl.b;
import hl.d;
import hl.e;
import hl.i;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.j;
import mm.n;
import n0.f;
import xa.l;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class AppPickerActivity extends i implements LogTag {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f8132o = 0;

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> componentManager;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public y2 honeySpaceManagerContainer;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Honey f8134k;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f8133j = "AppPickerActivity";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f8135l = k.G(new a(this));

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f8136m = k.G(new b(this, 1));

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f8137n = k.G(new b(this, 0));

    public AppPickerActivity() {
        k.l(registerForActivityResult(new c(), new f(19, this)), "registerForActivityResul…Pressed()\n        }\n    }");
    }

    public static void h(AppPickerActivity appPickerActivity, androidx.activity.result.a aVar) {
        k.m(appPickerActivity, "this$0");
        if (aVar.f672e == -1) {
            appPickerActivity.finish();
        } else {
            super.onBackPressed();
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8133j;
    }

    public final y2 i() {
        y2 y2Var = this.honeySpaceManagerContainer;
        if (y2Var != null) {
            return y2Var;
        }
        k.Z("honeySpaceManagerContainer");
        throw null;
    }

    public final void j(Context context) {
        finish();
        PackageUtils packageUtils = PackageUtils.INSTANCE;
        j jVar = this.f8137n;
        packageUtils.startHomeSettingActivity(context, ((HoneyScreenManager) jVar.getValue()).getSettingsValue());
        ((HoneyScreenManager) jVar.getValue()).gotoScreen(((HoneyScreenManager) jVar.getValue()).getPreviousState());
    }

    /* JADX WARN: Code duplicated, block: B:22:0x004d  */
    @Override // androidx.fragment.app.d0, androidx.activity.i, android.app.Activity
    public final void onActivityResult(int i6, int i10, Intent intent) {
        boolean z2;
        ResolveInfo resolveInfoResolveActivity;
        PackageManager packageManager;
        super.onActivityResult(i6, i10, intent);
        if (i10 != -1 || intent == null) {
            return;
        }
        Honey honey = this.f8134k;
        l lVar = honey instanceof l ? (l) honey : null;
        Context context = lVar != null ? lVar.getContext() : null;
        boolean z3 = true;
        if (Rune.Companion.getSUPPORT_CHINA_MODEL()) {
            z2 = true;
        } else {
            if (context == null || (packageManager = context.getPackageManager()) == null) {
                resolveInfoResolveActivity = null;
            } else {
                Intent intent2 = new Intent("android.speech.action.RECOGNIZE_SPEECH");
                intent2.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
                resolveInfoResolveActivity = packageManager.resolveActivity(intent2, PackageManager.ResolveInfoFlags.of(QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE));
            }
            if (resolveInfoResolveActivity == null) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            String stringExtra = intent.getStringExtra("samsung.honeyboard.extra.RESULTS");
            if (stringExtra != null && stringExtra.length() != 0) {
                z3 = false;
            }
            if (z3) {
                return;
            }
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new hl.c(this, stringExtra, null), 3, null);
            return;
        }
        ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra("android.speech.extra.RESULTS");
        if (stringArrayListExtra != null && !stringArrayListExtra.isEmpty()) {
            z3 = false;
        }
        if (z3) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new d(this, stringArrayListExtra.get(0), null), 3, null);
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onBackPressed() {
        Boolean boolValueOf = Boolean.valueOf(AppPickerUtils.INSTANCE.isFolderOpened());
        n nVar = null;
        if (!(!boolValueOf.booleanValue())) {
            boolValueOf = null;
        }
        if (boolValueOf != null) {
            boolValueOf.booleanValue();
            j(this);
            nVar = n.f17980a;
        }
        if (nVar == null) {
            finishAfterTransition();
        }
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        semExitMultiWindowMode();
        super.onConfigurationChanged(configuration);
        i().getWindowBound(this).update(this);
        Honey honey = this.f8134k;
        if (honey != null) {
            honey.clear();
        }
        Honey honey2 = this.f8134k;
        View view = honey2 != null ? honey2.getView() : null;
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.apps_picker_landscape_side_padding);
        if (configuration.orientation != 2) {
            SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
            Window window = getWindow();
            k.l(window, "window");
            systemUIControlUtils.showStatusBar(window);
            if (view != null) {
                view.setPadding(0, 0, 0, 0);
                return;
            }
            return;
        }
        SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
        Window window2 = getWindow();
        k.l(window2, "window");
        systemUIControlUtils2.hideStatusBar(window2);
        if (ModelFeature.Companion.isTabletModel()) {
            if (view != null) {
                view.setPadding(getResources().getDimensionPixelSize(R.dimen.apps_picker_landscape_side_padding_tablet), 0, 0, 0);
            }
        } else if (view != null) {
            view.setPadding(dimensionPixelSize, 0, dimensionPixelSize, 0);
        }
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        Flow flowOnEach;
        semExitMultiWindowMode();
        super.onCreate(bundle);
        LogTagBuildersKt.info(this, "AppPickerActivity onCreate");
        setContentView(R.layout.app_picker_activity);
        i().getWindowBound(this).update(this);
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new e(this, HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(i(), 0, 1, null), bundle, null), 3, null);
        MutableSharedFlow event = HoneySharedDataKt.getEvent((HoneySharedData) this.f8136m.getValue(), "CloseAppPicker");
        if (event != null && (flowOnEach = FlowKt.onEach(event, new hl.f(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, LifecycleOwnerKt.getLifecycleScope(this));
        }
        BackgroundManager backgroundManager = this.backgroundManager;
        if (backgroundManager == null) {
            k.Z("backgroundManager");
            throw null;
        }
        View rootView = getWindow().getDecorView().getRootView();
        k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
        Lifecycle lifecycle = getLifecycle();
        k.l(lifecycle, "lifecycle");
        backgroundManager.addViews(this, (ViewGroup) rootView, lifecycle);
        getWindow().setNavigationBarColor(getColor(R.color.apps_picker_bg_color));
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        LogTagBuildersKt.info(this, "AppPickerActivity.onDestroy()");
        AppPickerUtils.INSTANCE.setAppsPickerState(false);
        super.onDestroy();
        i().c(this);
        Honey honey = this.f8134k;
        if (honey != null) {
            honey.onDestroy();
        }
        this.f8134k = null;
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onMultiWindowModeChanged(boolean z2) {
        semExitMultiWindowMode();
        super.onMultiWindowModeChanged(z2);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        AppPickerUtils.INSTANCE.setAppsPickerState(false);
        super.onPause();
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        LogTagBuildersKt.info(this, "AppPickerActivity.onResume()");
        semExitMultiWindowMode();
        super.onResume();
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        k.m(bundle, "outState");
        super.onSaveInstanceState(bundle);
        bundle.putBoolean("apps_picker_restore_state", true);
        Honey honey = this.f8134k;
        l lVar = honey instanceof l ? (l) honey : null;
        if (lVar != null) {
            AppsPickerViewModel appsPickerViewModelC = lVar.c();
            LinkedHashMap linkedHashMap = lVar.f25281o;
            appsPickerViewModelC.getClass();
            k.m(linkedHashMap, "appList");
            LinkedHashMap linkedHashMap2 = appsPickerViewModelC.f6775r;
            linkedHashMap2.clear();
            linkedHashMap2.putAll(linkedHashMap);
        }
        if (lVar != null) {
            AppsPickerViewModel appsPickerViewModelC2 = lVar.c();
            boolean z2 = lVar.f25286t;
            appsPickerViewModelC2.f6776s = z2;
            if (z2) {
                AppsPickerViewModel appsPickerViewModelC3 = lVar.c();
                EditText editText = lVar.f25284r;
                appsPickerViewModelC3.f6777t = String.valueOf(editText != null ? editText.getText() : null);
            }
        }
    }

    @Override // android.app.Activity
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        View currentFocus = getCurrentFocus();
        if (currentFocus != null) {
            InputMethodManagerHelper.INSTANCE.hideKeyboard(this, currentFocus);
            Honey honey = this.f8134k;
            l lVar = honey instanceof l ? (l) honey : null;
            if (lVar != null) {
                lVar.f25286t = false;
                EditText editText = lVar.f25284r;
                if (editText != null) {
                    editText.clearFocus();
                }
            }
        }
        return super.onTouchEvent(motionEvent);
    }
}
