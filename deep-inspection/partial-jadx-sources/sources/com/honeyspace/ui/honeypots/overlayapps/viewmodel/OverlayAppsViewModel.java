package com.honeyspace.ui.honeypots.overlayapps.viewmodel;

import android.content.Context;
import android.graphics.Insets;
import android.view.WindowInsets;
import android.view.WindowManager;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.t;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import pc.a;
import pc.b;
import pc.c;

/* JADX INFO: loaded from: classes2.dex */
public final class OverlayAppsViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7047e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f7048h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SALogging f7049i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7050j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableStateFlow f7051k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableStateFlow f7052l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableStateFlow f7053m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableStateFlow f7054n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableStateFlow f7055o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableStateFlow f7056p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f7057q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public t f7058r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f7059s;

    @Inject
    public OverlayAppsViewModel(@ApplicationContext Context context, BroadcastDispatcher broadcastDispatcher, HoneySharedData honeySharedData, SALogging sALogging, GlobalSettingsDataSource globalSettingsDataSource) {
        Flow flowOnEach;
        k.m(context, "context");
        k.m(broadcastDispatcher, "broadcastDispatcher");
        k.m(honeySharedData, "honeySharedData");
        k.m(sALogging, "saLogging");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f7047e = context;
        this.f7048h = honeySharedData;
        this.f7049i = sALogging;
        this.f7050j = "AllAppsViewModel";
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        WindowManager windowManager = (WindowManager) systemService;
        Boolean bool = Boolean.FALSE;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(bool);
        this.f7051k = MutableStateFlow;
        this.f7052l = MutableStateFlow;
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow("");
        this.f7053m = MutableStateFlow2;
        this.f7054n = MutableStateFlow2;
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(bool);
        this.f7055o = MutableStateFlow3;
        this.f7056p = MutableStateFlow3;
        k.l(Insets.NONE, "NONE");
        this.f7057q = 1;
        Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getREDUCE_TRANSPARENCY_ENABLED()).getValue();
        this.f7059s = num != null && num.intValue() == 1;
        k.l(windowManager.getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars()), "it.windowInsets.getInset…Insets.Type.systemBars())");
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("com.samsung.android.launcher.CLOSE_EXTERNAL_VIEW", "android.intent.action.SCREEN_OFF", "com.samsung.app.honeyspace.edge.EDGE_OPENED", "android.intent.action.CLOSE_SYSTEM_DIALOGS", "com.samsung.systemui.statusbar.EXPANDED"), new a(this, null)), ViewModelKt.getViewModelScope(this));
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "OverlayAppsVisible");
        if (event != null && (flowOnEach = FlowKt.onEach(event, new b(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(this));
        }
        FlowKt.launchIn(FlowKt.onEach(OverlayAppsHelper.INSTANCE.getSendSaLoggingFlow(), new c(this, null)), ViewModelKt.getViewModelScope(this));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7050j;
    }
}
