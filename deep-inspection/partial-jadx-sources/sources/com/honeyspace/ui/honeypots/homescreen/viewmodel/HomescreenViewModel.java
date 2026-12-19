package com.honeyspace.ui.honeypots.homescreen.viewmodel;

import android.content.Context;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.j;
import sb.g;

/* JADX INFO: loaded from: classes2.dex */
public final class HomescreenViewModel extends ViewModel implements LogTag {
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableStateFlow C;
    public final MutableStateFlow D;
    public final MutableLiveData E;
    public final MutableLiveData F;
    public final MutableLiveData G;
    public final MutableLiveData H;
    public final HoneySpaceType I;
    public final MutableStateFlow J;
    public final StateFlow K;
    public final MutableStateFlow L;
    public final StateFlow M;
    public boolean N;
    public final InterpolatorUtil.EnterTransitionInterpolator O;
    public final InterpolatorUtil.ExitTransitionInterpolator P;
    public int Q;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6937e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f6938h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyScreenManager f6939i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final GlobalSettingsDataSource f6940j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f6941k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public g f6942l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f6943m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f6944n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableLiveData f6945o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableLiveData f6946p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableLiveData f6947q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableLiveData f6948r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableLiveData f6949s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableLiveData f6950t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f6951u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f6952v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f6953x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f6954y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f6955z;

    @Inject
    public HomescreenViewModel(@ApplicationContext Context context, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, GlobalSettingsDataSource globalSettingsDataSource, ClassicDexModeHelper classicDexModeHelper, HoneySpaceInfo honeySpaceInfo) {
        k.m(context, "context");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(classicDexModeHelper, "classicDexModeHelper");
        k.m(honeySpaceInfo, "spaceInfo");
        this.f6937e = context;
        this.f6938h = honeySharedData;
        this.f6939i = honeyScreenManager;
        this.f6940j = globalSettingsDataSource;
        this.f6941k = "HomescreenViewModel";
        this.f6943m = k.G(new ac.k(this, 0));
        this.f6944n = k.G(new ac.k(this, 1));
        MutableLiveData mutableLiveData = new MutableLiveData(Boolean.TRUE);
        this.f6945o = mutableLiveData;
        this.f6946p = mutableLiveData;
        Float fValueOf = Float.valueOf(1.0f);
        MutableLiveData mutableLiveData2 = new MutableLiveData(fValueOf);
        this.f6947q = mutableLiveData2;
        this.f6948r = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(fValueOf);
        this.f6949s = mutableLiveData3;
        this.f6950t = mutableLiveData3;
        MutableLiveData mutableLiveData4 = new MutableLiveData(fValueOf);
        this.f6951u = mutableLiveData4;
        this.f6952v = mutableLiveData4;
        MutableLiveData mutableLiveData5 = new MutableLiveData(0);
        this.w = mutableLiveData5;
        this.f6953x = mutableLiveData5;
        Float fValueOf2 = Float.valueOf(0.0f);
        MutableLiveData mutableLiveData6 = new MutableLiveData(fValueOf2);
        this.f6954y = mutableLiveData6;
        this.f6955z = mutableLiveData6;
        MutableLiveData mutableLiveData7 = new MutableLiveData(8);
        this.A = mutableLiveData7;
        this.B = mutableLiveData7;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(fValueOf2);
        this.C = MutableStateFlow;
        this.D = MutableStateFlow;
        MutableLiveData mutableLiveData8 = new MutableLiveData(fValueOf2);
        this.E = mutableLiveData8;
        this.F = mutableLiveData8;
        MutableLiveData mutableLiveData9 = new MutableLiveData(8);
        this.G = mutableLiveData9;
        this.H = mutableLiveData9;
        this.I = honeySpaceInfo.isDexSpace() ? HoneySpaceType.DEX_SPACE : honeySpaceInfo.isEasySpace() ? HoneySpaceType.EASY_SPACE : HoneySpaceType.ONE_UI_HOME_SPACE;
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(0);
        this.J = MutableStateFlow2;
        this.K = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(0);
        this.L = MutableStateFlow3;
        this.M = FlowKt.asStateFlow(MutableStateFlow3);
        this.O = new InterpolatorUtil.EnterTransitionInterpolator();
        this.P = new InterpolatorUtil.ExitTransitionInterpolator();
        FlowKt.launchIn(FlowKt.onEach(classicDexModeHelper.getDexModeState(), new ac.j(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public final void a(HoneyState honeyState, HoneyState honeyState2, float f10) {
        k.m(honeyState, "new");
        k.m(honeyState2, "current");
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        if (k.d(honeyState, edit)) {
            f(f10, true);
            return;
        }
        HomeScreen.Grid grid = HomeScreen.Grid.INSTANCE;
        if (k.d(honeyState, grid)) {
            g(f10, true);
            return;
        }
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        if (k.d(honeyState, normal)) {
            if (k.d(honeyState2, normal) ? true : k.d(honeyState2, edit)) {
                f(f10, false);
            } else if (k.d(honeyState2, grid)) {
                g(f10, false);
            }
        }
    }

    public final int b() {
        return this.f6937e.getResources().getDimensionPixelSize(R.dimen.swipe_vertical_transition_y);
    }

    public final void c() {
        this.f6954y.setValue(Float.valueOf(0.0f));
        this.C.setValue(Float.valueOf(this.Q));
        this.A.setValue(8);
    }

    public final void d(float f10, boolean z2) {
        float interpolation = this.P.getInterpolation(this.N ? 1.0f : f10);
        float f11 = 1.0f - (0.060000002f * interpolation);
        this.f6947q.setValue(Float.valueOf(f11));
        this.f6949s.setValue(Float.valueOf(f11));
        this.f6951u.setValue(Float.valueOf(1.0f - interpolation));
        this.w.setValue(z2 ? Integer.valueOf((int) ((-b()) * f10)) : Integer.valueOf((int) (b() * f10)));
    }

    public final void e() {
        LogTagBuildersKt.info(this, "resetProgress");
        MutableLiveData mutableLiveData = this.f6947q;
        Float fValueOf = Float.valueOf(1.0f);
        mutableLiveData.setValue(fValueOf);
        this.f6949s.setValue(fValueOf);
        this.f6951u.setValue(fValueOf);
        this.w.setValue(0);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void f(float f10, boolean z2) {
        MutableLiveData mutableLiveData = this.f6954y;
        mutableLiveData.setValue(z2 ? Float.valueOf(f10) : Float.valueOf(1 - f10));
        float f11 = this.Q;
        if (z2) {
            f10 = 1 - f10;
        }
        this.C.setValue(Float.valueOf(f11 * f10));
        this.A.setValue(Integer.valueOf(k.c((Float) mutableLiveData.getValue(), 0.0f) ? 8 : 0));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void g(float f10, boolean z2) {
        int iValueOf;
        MutableLiveData mutableLiveData = this.E;
        mutableLiveData.setValue(z2 ? Float.valueOf(f10) : Float.valueOf(1 - f10));
        MutableLiveData mutableLiveData2 = this.G;
        if (z2) {
            iValueOf = Integer.valueOf(k.c((Float) mutableLiveData.getValue(), 0.0f) ? 8 : 0);
        } else {
            iValueOf = 8;
        }
        mutableLiveData2.setValue(iValueOf);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6941k;
    }
}
