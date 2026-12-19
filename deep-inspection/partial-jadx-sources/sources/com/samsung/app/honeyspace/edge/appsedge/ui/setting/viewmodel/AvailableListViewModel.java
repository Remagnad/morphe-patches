package com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel;

import android.content.Context;
import android.content.res.Resources;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.view.WindowManager;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import ki.c;
import ki.d;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import lj.e;
import lj.f;
import lj.m;
import ni.b;
import nm.o;
import pi.k;
import pj.g;
import qi.a;

/* JADX INFO: loaded from: classes2.dex */
public final class AvailableListViewModel extends a {
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableLiveData C;
    public final MutableLiveData D;
    public final Handler E;
    public com.honeyspace.ui.common.widget.a F;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7787e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final lj.a f7788h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySharedData f7789i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final GlobalSettingsDataSource f7790j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final IconItemDataCreator f7791k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f7792l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableStateFlow f7793m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final StateFlow f7794n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableStateFlow f7795o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final StateFlow f7796p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableStateFlow f7797q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final StateFlow f7798r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableLiveData f7799s;

    @Inject
    public k settingUtils;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableLiveData f7800t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableStateFlow f7801u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final StateFlow f7802v;
    public final MutableStateFlow w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final StateFlow f7803x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f7804y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f7805z;

    @Inject
    public AvailableListViewModel(@ApplicationContext Context context, lj.a aVar, HoneySharedData honeySharedData, GlobalSettingsDataSource globalSettingsDataSource, IconItemDataCreator iconItemDataCreator) {
        gi.k.m(context, "context");
        gi.k.m(aVar, "repository");
        gi.k.m(honeySharedData, "sharedData");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(iconItemDataCreator, "itemDataCreator");
        this.f7787e = context;
        this.f7788h = aVar;
        this.f7789i = honeySharedData;
        this.f7790j = globalSettingsDataSource;
        this.f7791k = iconItemDataCreator;
        this.f7792l = "AppsEdge.AvailableListViewModel";
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.TRUE);
        this.f7793m = MutableStateFlow;
        this.f7794n = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(o.f18313e);
        this.f7795o = MutableStateFlow2;
        this.f7796p = FlowKt.asStateFlow(MutableStateFlow2);
        Object value = globalSettingsDataSource.get(ki.a.f16548i).getValue();
        gi.k.k(value, "null cannot be cast to non-null type kotlin.Int");
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow((Integer) value);
        this.f7797q = MutableStateFlow3;
        this.f7798r = FlowKt.asStateFlow(MutableStateFlow3);
        MutableLiveData mutableLiveData = new MutableLiveData("");
        this.f7799s = mutableLiveData;
        this.f7800t = mutableLiveData;
        Object value2 = globalSettingsDataSource.get(ki.a.f16549j).getValue();
        gi.k.k(value2, "null cannot be cast to non-null type kotlin.Int");
        MutableStateFlow MutableStateFlow4 = StateFlowKt.MutableStateFlow((Integer) value2);
        this.f7801u = MutableStateFlow4;
        this.f7802v = FlowKt.asStateFlow(MutableStateFlow4);
        Boolean bool = Boolean.FALSE;
        MutableStateFlow MutableStateFlow5 = StateFlowKt.MutableStateFlow(bool);
        this.w = MutableStateFlow5;
        this.f7803x = FlowKt.asStateFlow(MutableStateFlow5);
        MutableLiveData mutableLiveData2 = new MutableLiveData(bool);
        this.f7804y = mutableLiveData2;
        this.f7805z = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(bool);
        this.A = mutableLiveData3;
        this.B = mutableLiveData3;
        this.C = new MutableLiveData(new b());
        this.D = new MutableLiveData(new IconStyle(150, false, 0, 0, context.getResources().getColor(R.color.app_label_text_color, null), 0, 0.0f, true, 0.0f, 0.0f, 0.0f, 0, null, false, false, 24430, null));
        this.E = new Handler(Looper.getMainLooper());
    }

    @Override // qi.a
    public final StateFlow a() {
        return this.f7794n;
    }

    public final int b() {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        Object systemService = this.f7787e.getSystemService("window");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        ((WindowManager) systemService).getDefaultDisplay().getMetrics(displayMetrics);
        return displayMetrics.widthPixels;
    }

    public final int c() {
        ModelFeature.Companion companion = ModelFeature.Companion;
        boolean zIsFoldModel = companion.isFoldModel();
        Context context = this.f7787e;
        if (zIsFoldModel) {
            boolean z2 = c.f16551a;
            return ki.b.a() ? context.getResources().getDimensionPixelSize(R.dimen.settings_container_margin_cover_screen) : (int) context.getResources().getFraction(R.fraction.settings_available_margin_fold, b(), 1);
        }
        if (companion.isTabletModel()) {
            return (int) context.getResources().getFraction(context.getResources().getConfiguration().orientation == 2 ? R.fraction.settings_available_margin_tablet_land : R.fraction.settings_available_margin_tablet, b(), 1);
        }
        return context.getResources().getDimensionPixelSize(R.dimen.settings_container_margin);
    }

    public final int d() {
        if (!d.f16553b) {
            return 3;
        }
        boolean z2 = c.f16551a;
        return ki.b.a() ? 2 : 5;
    }

    public final void e() {
        if (this.F == null) {
            this.F = new com.honeyspace.ui.common.widget.a(23, this);
        }
        com.honeyspace.ui.common.widget.a aVar = this.F;
        if (aVar != null) {
            this.E.postDelayed(aVar, 1000L);
        }
        int iIntValue = ((Number) this.f7798r.getValue()).intValue();
        lj.a aVar2 = this.f7788h;
        if (iIntValue == 0) {
            m mVar = (m) aVar2;
            mVar.getClass();
            h(FlowKt.flow(new e(mVar, null)));
        } else {
            if (iIntValue != 1) {
                return;
            }
            if (((Number) this.f7802v.getValue()).intValue() != 0) {
                m mVar2 = (m) aVar2;
                mVar2.getClass();
                h(FlowKt.flow(new e(mVar2, null)));
            } else {
                m mVar3 = (m) aVar2;
                mVar3.getClass();
                h(FlowKt.flow(new f(mVar3, null)));
            }
        }
    }

    public final boolean f() {
        if (!((Boolean) this.f7803x.getValue()).booleanValue()) {
            return false;
        }
        Boolean bool = Boolean.FALSE;
        this.w.setValue(bool);
        this.A.setValue(bool);
        e();
        this.f7799s.setValue("");
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:30:0x00ef  */
    public final void g() {
        int fraction;
        int i6;
        int i10;
        k kVar = this.settingUtils;
        if (kVar == null) {
            gi.k.Z("settingUtils");
            throw null;
        }
        Context context = this.f7787e;
        gi.k.m(context, "context");
        int iA = kVar.a(context.getResources().getDimensionPixelSize(R.dimen.edge_panel_height), true);
        k kVar2 = this.settingUtils;
        if (kVar2 == null) {
            gi.k.Z("settingUtils");
            throw null;
        }
        int iC = kVar2.c((int) context.getResources().getFraction(R.fraction.apps_panel_width_by_panel_height, iA, 1), true);
        int fraction2 = (int) context.getResources().getFraction(R.fraction.apps_item_height_by_panel_height, iA, 1);
        boolean z2 = c.f16551a;
        int fraction3 = 0;
        if (ki.b.c()) {
            fraction2 = (int) context.getResources().getFraction(R.fraction.setting_available_item_size, iA, 1);
            int iB = b() - iC;
            Resources resources = context.getResources();
            gi.k.l(resources, "context.resources");
            int dimensionPixelSize = (((iB - (ki.b.c() ? resources.getDimensionPixelSize(R.dimen.settings_floating_panel_margin_tab) : resources.getDimensionPixelSize(R.dimen.settings_floating_panel_margin_phone))) - (c() * 2)) / d()) * 2;
            fraction = (int) (dimensionPixelSize > iC ? context.getResources().getFraction(R.fraction.setting_available_icon_size, iC, 1) : context.getResources().getFraction(R.fraction.setting_available_icon_size, dimensionPixelSize, 1));
            int fraction4 = (int) context.getResources().getFraction(R.fraction.apps_icon_max_size_by_height, fraction2, 1);
            if (fraction > fraction4) {
                i6 = fraction4;
            }
            this.C.setValue(new b(fraction3, fraction2));
            MutableLiveData mutableLiveData = this.D;
            if (context.getResources().getConfiguration().orientation == 1) {
                i10 = 2;
            } else {
                i10 = 1;
            }
            mutableLiveData.setValue(new IconStyle(i6, false, 0, i10, context.getResources().getColor(R.color.app_label_text_color, null), 0, 0.0f, true, 0.0f, 0.0f, 0.0f, 0, null, false, false, 24422, null));
        }
        fraction3 = (ModelFeature.Companion.isFoldModel() && ki.b.a()) ? 0 : (int) context.getResources().getFraction(R.fraction.apps_icon_width_by_panel_width, iC, 1);
        fraction = (int) context.getResources().getFraction(R.fraction.apps_icon_height_by_panel_width, iC, 1);
        i6 = fraction;
        this.C.setValue(new b(fraction3, fraction2));
        MutableLiveData mutableLiveData2 = this.D;
        if (context.getResources().getConfiguration().orientation == 1) {
            i10 = 2;
        } else {
            i10 = 1;
        }
        mutableLiveData2.setValue(new IconStyle(i6, false, 0, i10, context.getResources().getColor(R.color.app_label_text_color, null), 0, 0.0f, true, 0.0f, 0.0f, 0.0f, 0, null, false, false, 24422, null));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7792l;
    }

    public final void h(Flow flow) {
        FlowKt.launchIn(FlowKt.onEach(flow, new g(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public final void i(String str) {
        if (str.length() == 0) {
            e();
        } else {
            if (this.F == null) {
                this.F = new com.honeyspace.ui.common.widget.a(23, this);
            }
            com.honeyspace.ui.common.widget.a aVar = this.F;
            if (aVar != null) {
                this.E.postDelayed(aVar, 1000L);
            }
            int iIntValue = ((Number) this.f7798r.getValue()).intValue();
            m mVar = (m) this.f7788h;
            mVar.getClass();
            h(FlowKt.flow(new lj.g(iIntValue, mVar, str, null)));
        }
        this.f7799s.setValue(str);
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        ((m) this.f7788h).f17187p.clear();
    }
}
