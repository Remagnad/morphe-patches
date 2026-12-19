package com.honeyspace.ui.honeypots.recentscreen.viewmodel;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.net.Uri;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.WindowInsets;
import android.view.WindowManager;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;
import mm.j;
import rc.h;
import sf.b;
import sf.e;
import sf.f;
import sf.g;
import uc.a;
import xc.c;
import xc.d;
import xc.i;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes2.dex */
public final class RecentscreenViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public static final SettingsKey f7062b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final SettingsKey f7063c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public static final SettingsKey f7064d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public static final SettingsKey f7065e0;
    public static final SettingsKey f0;
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableLiveData C;
    public final MutableLiveData D;
    public final MutableLiveData E;
    public final MutableLiveData F;
    public final MutableLiveData G;
    public final MutableLiveData H;
    public final MutableLiveData I;
    public final MutableLiveData J;
    public final MutableLiveData K;
    public final MutableLiveData L;
    public final MutableLiveData M;
    public final MutableLiveData N;
    public final MutableLiveData O;
    public final MutableLiveData P;
    public final MutableLiveData Q;
    public final MutableLiveData R;
    public final MutableLiveData S;
    public final MutableLiveData T;
    public final MutableLiveData U;
    public final MutableLiveData V;
    public final MutableLiveData W;
    public final MutableLiveData X;
    public final MutableLiveData Y;
    public WindowBounds Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final boolean f7066a0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7067e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f7068h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e f7069i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final f f7070j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final DeviceStatusSource f7071k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final GlobalSettingsDataSource f7072l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySpaceUtility f7073m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final PreferenceDataSource f7074n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final sf.a f7075o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final TaskChangerRepository f7076p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f7077q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j f7078r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final j f7079s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableLiveData f7080t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f7081u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f7082v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f7083x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f7084y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f7085z;

    static {
        SettingsKey.Type type = SettingsKey.Type.SECURE;
        SettingsKey.Data data = SettingsKey.Data.INT;
        f7062b0 = new SettingsKey(type, "task_changer_key_suggested_apps", data, 1);
        f7063c0 = new SettingsKey(type, "key_toggle_plugin", data, 0);
        f7064d0 = new SettingsKey(type, "task_changer_key_search_bar", data, 1);
        f7065e0 = new SettingsKey(type, "task_changer_key_mini_mode", data, 0);
        f0 = new SettingsKey(type, "key_layout_type", data, Integer.valueOf(ModelFeature.Companion.isTabletModel() ? 1 : 0));
    }

    @Inject
    public RecentscreenViewModel(@ApplicationContext Context context, a aVar, e eVar, f fVar, b bVar, DeviceStatusSource deviceStatusSource, g gVar, GlobalSettingsDataSource globalSettingsDataSource, HoneySpaceUtility honeySpaceUtility, PreferenceDataSource preferenceDataSource, sf.a aVar2, TaskChangerRepository taskChangerRepository) {
        k.m(context, "context");
        k.m(aVar, "recentscreenRepository");
        k.m(eVar, "suggestedAppsEnabled");
        k.m(fVar, "suggestedAppsTop");
        k.m(bVar, "subViewsFullscreenProgress");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(gVar, "taskSwiping");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(honeySpaceUtility, "honeySpaceUtility");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(aVar2, "backKeyPressed");
        k.m(taskChangerRepository, "taskChangerRepository");
        this.f7067e = context;
        this.f7068h = aVar;
        this.f7069i = eVar;
        this.f7070j = fVar;
        this.f7071k = deviceStatusSource;
        this.f7072l = globalSettingsDataSource;
        this.f7073m = honeySpaceUtility;
        this.f7074n = preferenceDataSource;
        this.f7075o = aVar2;
        this.f7076p = taskChangerRepository;
        this.f7077q = "RecentscreenViewModel";
        this.f7078r = k.G(new n(this, 0));
        this.f7079s = k.G(new n(this, 1));
        Float fValueOf = Float.valueOf(1.0f);
        MutableLiveData mutableLiveData = new MutableLiveData(fValueOf);
        this.f7080t = mutableLiveData;
        this.f7081u = mutableLiveData;
        MutableLiveData mutableLiveData2 = new MutableLiveData(fValueOf);
        this.f7082v = mutableLiveData2;
        this.w = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(0);
        this.f7083x = mutableLiveData3;
        this.f7084y = mutableLiveData3;
        Boolean bool = Boolean.FALSE;
        MutableLiveData mutableLiveData4 = new MutableLiveData(bool);
        this.f7085z = mutableLiveData4;
        this.A = mutableLiveData4;
        MutableLiveData mutableLiveData5 = new MutableLiveData(new tc.a(null, null, null, null, null));
        this.B = mutableLiveData5;
        this.C = mutableLiveData5;
        MutableLiveData mutableLiveData6 = new MutableLiveData(bool);
        this.D = mutableLiveData6;
        this.E = mutableLiveData6;
        MutableLiveData mutableLiveData7 = new MutableLiveData(bool);
        this.F = mutableLiveData7;
        this.G = mutableLiveData7;
        MutableLiveData mutableLiveData8 = new MutableLiveData(bool);
        this.H = mutableLiveData8;
        this.I = mutableLiveData8;
        Boolean bool2 = Boolean.TRUE;
        MutableLiveData mutableLiveData9 = new MutableLiveData(bool2);
        this.J = mutableLiveData9;
        this.K = mutableLiveData9;
        MutableLiveData mutableLiveData10 = new MutableLiveData(bool);
        this.L = mutableLiveData10;
        this.M = mutableLiveData10;
        Float fValueOf2 = Float.valueOf(0.0f);
        MutableLiveData mutableLiveData11 = new MutableLiveData(fValueOf2);
        this.N = mutableLiveData11;
        this.O = mutableLiveData11;
        MutableLiveData mutableLiveData12 = new MutableLiveData(fValueOf2);
        this.P = mutableLiveData12;
        this.Q = mutableLiveData12;
        MutableLiveData mutableLiveData13 = new MutableLiveData(fValueOf2);
        this.R = mutableLiveData13;
        this.S = mutableLiveData13;
        LogTagBuildersKt.info(this, "init");
        SharedPreferences sharedPreferences = context.getSharedPreferences(TaskbarUtil.TASKBAR_LEGACY_SHARD_PREFS, 0);
        if (sharedPreferences.contains(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS)) {
            boolean z2 = sharedPreferences.getBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, true);
            b().edit().putBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, z2).apply();
            sharedPreferences.edit().remove(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS).apply();
            LogTagBuildersKt.info(this, "migrated suggested apps: " + z2);
        }
        eVar.setValue(Boolean.valueOf(b().getBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, true)));
        boolean zBooleanValue = ((Boolean) eVar.getValue()).booleanValue();
        int i6 = Settings.Secure.getInt(context.getContentResolver(), "task_changer_key_suggested_apps", -1);
        if (zBooleanValue != i6) {
            LogTagBuildersKt.info(this, "initSuggestedAppsSettings prefValue: " + (zBooleanValue ? 1 : 0) + " globalSettingSuggestedApps: " + i6);
            Settings.Secure.putInt(context.getContentResolver(), "task_changer_key_suggested_apps", zBooleanValue ? 1 : 0);
            context.getContentResolver().notifyChange(Uri.parse("content://settings/secure/task_changer_key_suggested_apps"), null);
        }
        FlowKt.launchIn(FlowKt.onEach(((h) aVar).f21636n, new xc.e(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(bVar, new xc.f(this, null)), ViewModelKt.getViewModelScope(this));
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new xc.g(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new xc.h(this, null), 3, null);
        FlowKt.launchIn(FlowKt.onEach(gVar, new i(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(preferenceDataSource.getHomeUp().getEnabled(), new xc.j(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(f7063c0), new xc.k(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(f7064d0), new l(this, null)), ViewModelKt.getViewModelScope(this));
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new xc.b(this, null), 3, null);
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(f7065e0), new c(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(f0), new d(this, null)), ViewModelKt.getViewModelScope(this));
        MutableLiveData mutableLiveData14 = new MutableLiveData(bool2);
        this.T = mutableLiveData14;
        this.U = mutableLiveData14;
        MutableLiveData mutableLiveData15 = new MutableLiveData(bool);
        this.V = mutableLiveData15;
        this.W = mutableLiveData15;
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        MutableLiveData mutableLiveData16 = new MutableLiveData(((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout()));
        this.X = mutableLiveData16;
        this.Y = mutableLiveData16;
        this.Z = new WindowBounds(null, null, 0, 0, null, null, null, null, null, null, null, null, null, 8191, null);
        this.f7066a0 = ModelFeature.Companion.isTabletModel();
    }

    public static final void a(RecentscreenViewModel recentscreenViewModel, boolean z2) {
        Integer num;
        LogTagBuildersKt.info(recentscreenViewModel, "taskChangerEnabled: " + z2 + ", homeUp: " + recentscreenViewModel.G);
        MutableLiveData mutableLiveData = recentscreenViewModel.J;
        SettingsKey settingsKey = f7064d0;
        GlobalSettingsDataSource globalSettingsDataSource = recentscreenViewModel.f7072l;
        Integer num2 = (Integer) globalSettingsDataSource.get(settingsKey).getValue();
        boolean z3 = false;
        mutableLiveData.setValue(TaskSceneExtensionKt.getFirst(z2, Boolean.valueOf(num2 != null && num2.intValue() == 1), Boolean.TRUE));
        Object value = globalSettingsDataSource.get(f0).getValue();
        k.k(value, "null cannot be cast to non-null type kotlin.Int");
        int iIntValue = ((Integer) value).intValue();
        boolean z9 = (iIntValue == 3 || iIntValue == 4) ? false : true;
        MutableLiveData mutableLiveData2 = recentscreenViewModel.L;
        if (z2 && (num = (Integer) globalSettingsDataSource.get(f7065e0).getValue()) != null && num.intValue() == 1 && z9) {
            z3 = true;
        }
        mutableLiveData2.setValue(Boolean.valueOf(z3));
    }

    public final SharedPreferences b() {
        Object value = this.f7078r.getValue();
        k.l(value, "<get-sharedPrefs>(...)");
        return (SharedPreferences) value;
    }

    public final boolean c() {
        ModelFeature.Companion companion = ModelFeature.Companion;
        return companion.isTabletModel() || (companion.isFoldModel() && ContextExtensionKt.isMainDisplay(this.f7067e));
    }

    public final void d(Context context) {
        k.m(context, "context");
        MutableLiveData mutableLiveData = this.X;
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        mutableLiveData.setValue(((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout()));
    }

    public final void e(Context context) {
        float height;
        k.m(context, "context");
        Resources resources = context.getResources();
        if (k.d(this.M.getValue(), Boolean.TRUE)) {
            TypedValue typedValue = new TypedValue();
            resources.getValue(R.integer.mini_mode_top_margin, typedValue, true);
            float f10 = typedValue.getFloat();
            WindowBounds windowBound = this.f7073m.getWindowBound(context);
            windowBound.update(context);
            RecentStyler recentStyler = (RecentStyler) this.f7079s.getValue();
            recentStyler.setRecentStyleData(recentStyler.getRecent(), ViewModelKt.getViewModelScope(this), context);
            height = windowBound.getHeight() * f10;
        } else {
            height = 0.0f;
        }
        MutableLiveData mutableLiveData = this.R;
        MutableLiveData mutableLiveData2 = this.P;
        MutableLiveData mutableLiveData3 = this.N;
        if (this.f7066a0) {
            mutableLiveData3.setValue(Float.valueOf(resources.getDimensionPixelSize(R.dimen.search_margin_top_tablet) + height));
            mutableLiveData2.setValue(Float.valueOf(resources.getDimensionPixelSize(R.dimen.more_margin_top_tablet) + height));
            mutableLiveData.setValue(Float.valueOf(height + resources.getDimensionPixelSize(R.dimen.fgs_small_button_margin_top_fixed)));
        } else if (ModelFeature.Companion.isFoldModel() && ContextExtensionKt.isMainDisplay(context)) {
            mutableLiveData3.setValue(Float.valueOf(resources.getDimensionPixelSize(R.dimen.search_margin_top_main_fold) + height));
            mutableLiveData2.setValue(Float.valueOf(resources.getDimensionPixelSize(R.dimen.more_margin_top_main_fold) + height));
            mutableLiveData.setValue(Float.valueOf(height + resources.getDimensionPixelSize(R.dimen.fgs_small_button_margin_top_fixed)));
        } else {
            mutableLiveData3.setValue(Float.valueOf(resources.getDimensionPixelSize(R.dimen.search_margin_top) + height));
            mutableLiveData2.setValue(Float.valueOf(resources.getDimensionPixelSize(R.dimen.more_margin_top) + height));
            mutableLiveData.setValue(Float.valueOf(height + resources.getDimensionPixelSize(R.dimen.fgs_small_button_margin_top)));
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7077q;
    }
}
