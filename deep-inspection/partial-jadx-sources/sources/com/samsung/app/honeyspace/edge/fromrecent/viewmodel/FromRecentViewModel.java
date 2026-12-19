package com.samsung.app.honeyspace.edge.fromrecent.viewmodel;

import android.content.ComponentName;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Looper;
import android.view.Display;
import android.view.WindowManager;
import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.iconview.style.FlipIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldFrontIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.IconStyleFactory;
import com.honeyspace.ui.common.iconview.style.PhoneIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.TabletIconStyleFactory;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import ki.c;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import lk.a;
import lk.e;
import lk.f;
import lk.i;
import lk.j;
import lk.t;
import ni.b;
import nm.o;
import pi.k;
import sk.d;
import y0.g;

/* JADX INFO: loaded from: classes2.dex */
public final class FromRecentViewModel extends ViewModel implements LogTag {
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableLiveData C;
    public final MutableLiveData D;
    public final MutableLiveData E;
    public final MutableLiveData F;
    public final MutableLiveData G;
    public final g H;
    public int I;
    public final MutableStateFlow J;
    public final StateFlow K;
    public final MutableStateFlow L;
    public final StateFlow M;
    public final MutableStateFlow N;
    public final StateFlow O;
    public final MutableStateFlow P;
    public final StateFlow Q;
    public final MutableStateFlow R;
    public final StateFlow S;
    public final MutableStateFlow T;
    public final StateFlow U;
    public final MutableStateFlow V;
    public final StateFlow W;
    public final MutableStateFlow X;
    public final StateFlow Y;
    public final Context Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final d f8019a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final int f8020b0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f8021e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f8022h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final gi.a f8023i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final k f8024j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f8025k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableStateFlow f8026l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final StateFlow f8027m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableStateFlow f8028n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final StateFlow f8029o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableStateFlow f8030p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final StateFlow f8031q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableStateFlow f8032r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final StateFlow f8033s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableStateFlow f8034t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final StateFlow f8035u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f8036v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f8037x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f8038y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f8039z;

    @Inject
    public FromRecentViewModel(@ApplicationContext Context context, a aVar, gi.a aVar2, k kVar) {
        gi.k.m(context, "context");
        gi.k.m(aVar, "repository");
        gi.k.m(aVar2, "appLauncher");
        gi.k.m(kVar, "settingUtils");
        this.f8021e = context;
        this.f8022h = aVar;
        this.f8023i = aVar2;
        this.f8024j = kVar;
        this.f8025k = "FromRecent.ViewModel";
        o oVar = o.f18313e;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(oVar);
        this.f8026l = MutableStateFlow;
        this.f8027m = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(oVar);
        this.f8028n = MutableStateFlow2;
        this.f8029o = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(oVar);
        this.f8030p = MutableStateFlow3;
        this.f8031q = FlowKt.asStateFlow(MutableStateFlow3);
        MutableStateFlow MutableStateFlow4 = StateFlowKt.MutableStateFlow(oVar);
        this.f8032r = MutableStateFlow4;
        this.f8033s = FlowKt.asStateFlow(MutableStateFlow4);
        MutableStateFlow MutableStateFlow5 = StateFlowKt.MutableStateFlow(oVar);
        this.f8034t = MutableStateFlow5;
        this.f8035u = FlowKt.asStateFlow(MutableStateFlow5);
        MutableLiveData mutableLiveData = new MutableLiveData(Boolean.FALSE);
        this.f8036v = mutableLiveData;
        this.w = mutableLiveData;
        MutableLiveData mutableLiveData2 = new MutableLiveData("");
        this.f8037x = mutableLiveData2;
        this.f8038y = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(4);
        this.f8039z = mutableLiveData3;
        this.A = mutableLiveData3;
        MutableLiveData mutableLiveData4 = new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null));
        this.B = mutableLiveData4;
        this.C = mutableLiveData4;
        MutableLiveData mutableLiveData5 = new MutableLiveData(new b());
        this.D = mutableLiveData5;
        this.E = mutableLiveData5;
        MutableLiveData mutableLiveData6 = new MutableLiveData(new b());
        this.F = mutableLiveData6;
        this.G = mutableLiveData6;
        Looper mainLooper = Looper.getMainLooper();
        gi.k.l(mainLooper, "getMainLooper()");
        this.H = new g(this, mainLooper);
        this.I = -1;
        MutableStateFlow MutableStateFlow6 = StateFlowKt.MutableStateFlow(0);
        this.J = MutableStateFlow6;
        this.K = FlowKt.asStateFlow(MutableStateFlow6);
        MutableStateFlow MutableStateFlow7 = StateFlowKt.MutableStateFlow(Integer.valueOf(context.getResources().getDimensionPixelSize(R.dimen.header_height)));
        this.L = MutableStateFlow7;
        this.M = FlowKt.asStateFlow(MutableStateFlow7);
        MutableStateFlow MutableStateFlow8 = StateFlowKt.MutableStateFlow(0);
        this.N = MutableStateFlow8;
        this.O = FlowKt.asStateFlow(MutableStateFlow8);
        MutableStateFlow MutableStateFlow9 = StateFlowKt.MutableStateFlow(Float.valueOf(context.getResources().getDimension(R.dimen.header_title_text_size)));
        this.P = MutableStateFlow9;
        this.Q = FlowKt.asStateFlow(MutableStateFlow9);
        MutableStateFlow MutableStateFlow10 = StateFlowKt.MutableStateFlow(Integer.valueOf(context.getResources().getDimensionPixelSize(R.dimen.header_button_ripple_size)));
        this.R = MutableStateFlow10;
        this.S = FlowKt.asStateFlow(MutableStateFlow10);
        MutableStateFlow MutableStateFlow11 = StateFlowKt.MutableStateFlow(Integer.valueOf(context.getResources().getDimensionPixelSize(R.dimen.header_button_ripple_size)));
        this.T = MutableStateFlow11;
        this.U = FlowKt.asStateFlow(MutableStateFlow11);
        MutableStateFlow MutableStateFlow12 = StateFlowKt.MutableStateFlow(Integer.valueOf(context.getResources().getDimensionPixelSize(R.dimen.header_button_icon_size)));
        this.V = MutableStateFlow12;
        this.W = FlowKt.asStateFlow(MutableStateFlow12);
        MutableStateFlow MutableStateFlow13 = StateFlowKt.MutableStateFlow(Integer.valueOf(context.getResources().getDimensionPixelSize(R.dimen.header_button_margin)));
        this.X = MutableStateFlow13;
        this.Y = FlowKt.asStateFlow(MutableStateFlow13);
        ModelFeature.Companion companion = ModelFeature.Companion;
        int i6 = 1;
        this.f8020b0 = companion.isTabletModel() ? 2 : companion.isFoldModel() ? 3 : companion.isFlipModel() ? 4 : 1;
        Context contextCreateWindowContext = context.createWindowContext(2038, null);
        gi.k.l(contextCreateWindowContext, "context.createWindowCont…ERLAY,\n        null\n    )");
        this.Z = contextCreateWindowContext;
        int i10 = context.getResources().getDisplayMetrics().widthPixels;
        boolean z2 = c.f16551a;
        MutableStateFlow6.setValue(Integer.valueOf((int) (ki.b.c() ? context.getResources().getFraction(R.fraction.list_container_side_margin_tablet, i10, 1) : context.getResources().getFraction(R.fraction.list_container_side_margin_phone, i10, 1))));
        int iWidth = e().width();
        iWidth = ki.b.c() ? iWidth / 2 : iWidth;
        Display display = context.getDisplay();
        Integer numValueOf = display != null ? Integer.valueOf(display.getRotation()) : null;
        if ((numValueOf == null || numValueOf.intValue() != 0) && (numValueOf == null || numValueOf.intValue() != 2)) {
            i6 = 2;
        }
        o(iWidth, i6);
        t tVar = (t) aVar;
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new f(tVar, null)), new lk.g(null)), new sk.a(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new lk.b(tVar, null)), new lk.c(null)), new sk.b(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new lk.d(tVar, null)), new e(null)), new sk.c(this, null)), ViewModelKt.getViewModelScope(this));
        q("");
        this.f8019a0 = new d(this);
    }

    public static final void a(FromRecentViewModel fromRecentViewModel, ComponentName componentName) {
        fromRecentViewModel.getClass();
        if (componentName == null || gi.k.d(componentName.getClassName(), "com.android.internal.app.ResolverActivity") || gi.k.d(componentName.getClassName(), "com.samsung.app.honeyspace.edge.fromrecent.FromRecentActivity")) {
            return;
        }
        g gVar = fromRecentViewModel.H;
        if (gVar.hasMessages(0)) {
            gVar.removeMessages(0);
        }
        gVar.sendEmptyMessageDelayed(0, 1000L);
    }

    public final int b(boolean z2) {
        Resources resourcesE;
        int identifier;
        int identifier2;
        int iWidth = e().width();
        int dimensionPixelSize = 0;
        Context context = this.f8021e;
        if (!z2 && (identifier = (resourcesE = com.honeyspace.ui.common.parser.a.e(context, "context", "context.getResources()")).getIdentifier("config_showNavigationBar", "bool", "android")) > 0 && resourcesE.getBoolean(identifier) && (identifier2 = resourcesE.getIdentifier("navigation_bar_height", "dimen", "android")) > 0) {
            dimensionPixelSize = resourcesE.getDimensionPixelSize(identifier2);
        }
        int iIntValue = (((iWidth / 2) - dimensionPixelSize) - (((Number) this.J.getValue()).intValue() * 2)) - context.getResources().getDimensionPixelSize(R.dimen.split_divider_width);
        return z2 ? iIntValue / 3 : iIntValue / 4;
    }

    public final MutableLiveData c() {
        return this.C;
    }

    public final MutableLiveData d() {
        return this.E;
    }

    public final Rect e() {
        Object systemService = this.f8021e.getSystemService("window");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        Rect bounds = ((WindowManager) systemService).getMaximumWindowMetrics().getBounds();
        gi.k.l(bounds, "context.getSystemService…ximumWindowMetrics.bounds");
        return bounds;
    }

    public final StateFlow f() {
        return this.f8029o;
    }

    public final StateFlow g() {
        return this.f8031q;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8025k;
    }

    public final StateFlow h() {
        return this.f8027m;
    }

    public final StateFlow i() {
        return this.f8033s;
    }

    public final MutableLiveData j() {
        return this.f8038y;
    }

    public final d k() {
        return this.f8019a0;
    }

    public final StateFlow l() {
        return this.f8035u;
    }

    public final MutableLiveData m() {
        return this.G;
    }

    public final void n(int i6) {
        this.I = i6;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void o(int i6, int i10) {
        IconStyleFactory phoneIconStyleFactory;
        Point point;
        Integer num;
        Integer num2;
        boolean z2 = c.f16551a;
        boolean zC = ki.b.c();
        k kVar = this.f8024j;
        Context context = this.f8021e;
        float fraction = context.getResources().getFraction(R.fraction.icon_size_by_panel_width, kVar.d(context, zC), 1);
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        SettingsKey<Integer> edge_panel_enable = globalSettingKeys.getEDGE_PANEL_ENABLE();
        GlobalSettingsDataSource globalSettingsDataSource = kVar.f20389a;
        Integer num3 = (Integer) globalSettingsDataSource.get(edge_panel_enable).getValue();
        int i11 = 4;
        if (!(num3 != null && num3.intValue() == 1 && (num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getEASY_MODE_SWITCH()).getValue()) != null && num.intValue() == 1 && (num2 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getMINIMAL_BATTERY_USE()).getValue()) != null && num2.intValue() == 0)) {
            int i12 = this.f8020b0;
            int iG = b3.g(i12);
            Context context2 = this.Z;
            if (iG == 0) {
                phoneIconStyleFactory = new PhoneIconStyleFactory(context2);
            } else if (iG == 1) {
                phoneIconStyleFactory = new TabletIconStyleFactory(context2);
            } else if (iG == 2) {
                phoneIconStyleFactory = ki.b.a() ? new FoldFrontIconStyleFactory(context2) : new FoldMainIconStyleFactory(context2);
            } else {
                if (iG != 3) {
                    throw new y();
                }
                phoneIconStyleFactory = new FlipIconStyleFactory(context2);
            }
            int iG2 = b3.g(i12);
            if (iG2 == 0) {
                point = new Point(4, 5);
            } else if (iG2 == 1) {
                point = ((TabletIconStyleFactory) phoneIconStyleFactory).isLargeTablet() ? new Point(8, 5) : new Point(6, 5);
            } else if (iG2 != 2) {
                if (iG2 != 3) {
                    throw new y();
                }
                point = new Point(4, 5);
            } else {
                point = ki.b.a() ? new Point(4, 5) : new Point(6, 5);
            }
            float iconSize = phoneIconStyleFactory.getIconStyle(point, 0).getIconSize();
            if (fraction > iconSize || fraction < 0.7f * iconSize) {
                fraction = iconSize;
            }
        }
        IconStyle iconStyle = new IconStyle((int) fraction, false, 0, 2, context.getResources().getColor(R.color.icon_label_color, null), 0, 0.0f, true, 0.0f, 0.0f, 0.0f, 0, null, false, false, 24422, null);
        MutableLiveData mutableLiveData = this.B;
        mutableLiveData.setValue(iconStyle);
        boolean z3 = i10 == 1;
        if (!z3 || zC) {
            int iB = b(z3);
            int i13 = zC ? 6 : 5;
            int i14 = i6 / iB;
            i11 = i14 < 2 ? 2 : i14;
            if (i11 > i13) {
                i11 = i13;
            }
        }
        Integer numValueOf = Integer.valueOf(i11);
        MutableLiveData mutableLiveData2 = this.f8039z;
        mutableLiveData2.setValue(numValueOf);
        IconStyle iconStyle2 = (IconStyle) mutableLiveData.getValue();
        MutableLiveData mutableLiveData3 = this.D;
        if (iconStyle2 != null) {
            int iconSize2 = iconStyle2.getIconSize();
            Integer num4 = (Integer) mutableLiveData2.getValue();
            if (num4 != null) {
                mutableLiveData3.setValue(new b((int) context.getResources().getFraction(R.fraction.item_layout_width, i6 / num4.intValue(), 1), (int) context.getResources().getFraction(R.fraction.item_layout_height, iconSize2, 1)));
            }
        }
        if (ki.d.f16560i) {
            boolean z9 = i10 == 1;
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.recent_thumbnail_margin) * 2;
            int iB2 = b(z9) - dimensionPixelSize;
            b bVar = (b) mutableLiveData3.getValue();
            if (bVar != null) {
                int iMin = Integer.min(bVar.f18217a - dimensionPixelSize, iB2);
                this.F.setValue(new b(iMin, (int) (z9 ? context.getResources().getFraction(R.fraction.thumbnail_height, iMin, 1) : context.getResources().getFraction(R.fraction.thumbnail_height_land, iMin, 1))));
            }
        }
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        ((t) this.f8022h).f17272r.clear();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x005e  */
    public final void p(int i6) {
        int dimensionPixelSize;
        float dimension;
        Context context = this.f8021e;
        Resources resources = context.getResources();
        int dimensionPixelSize2 = 0;
        if (i6 == 2 && !ki.d.f16557f) {
            Configuration configuration = resources.getConfiguration();
            gi.k.l(configuration, "res.configuration");
            configuration.orientation = 2;
            Context contextCreateConfigurationContext = context.createConfigurationContext(configuration);
            gi.k.l(contextCreateConfigurationContext, "context.createConfigurationContext(configuration)");
            int identifier = contextCreateConfigurationContext.getResources().getIdentifier("status_bar_height", "dimen", "android");
            dimensionPixelSize2 = identifier > 0 ? contextCreateConfigurationContext.getResources().getDimensionPixelSize(identifier) : 0;
            dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.header_height_landscape);
            dimension = resources.getDimension(R.dimen.header_title_text_size_landscape);
        } else if (i6 != 1) {
            boolean z2 = c.f16551a;
            if (ki.b.c()) {
                dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.header_top_margin);
                dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.header_height);
                dimension = resources.getDimension(R.dimen.header_title_text_size);
            } else {
                dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.header_height_landscape);
                dimension = resources.getDimension(R.dimen.header_title_text_size_landscape);
            }
        } else {
            dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.header_top_margin);
            dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.header_height);
            dimension = resources.getDimension(R.dimen.header_title_text_size);
        }
        float f10 = context.getResources().getConfiguration().fontScale;
        if (f10 > 1.3f) {
            f10 = 1.3f;
        }
        this.L.setValue(Integer.valueOf(dimensionPixelSize));
        this.N.setValue(Integer.valueOf(dimensionPixelSize2));
        this.P.setValue(Float.valueOf(dimension * f10));
        Resources resources2 = context.getResources();
        this.R.setValue(Integer.valueOf(resources2.getDimensionPixelSize(R.dimen.header_button_size)));
        this.T.setValue(Integer.valueOf(resources2.getDimensionPixelSize(R.dimen.header_button_ripple_size)));
        this.V.setValue(Integer.valueOf(resources2.getDimensionPixelSize(R.dimen.header_button_icon_size)));
        this.X.setValue(Integer.valueOf(resources2.getDimensionPixelSize(R.dimen.header_button_margin)));
    }

    public final void q(String str) {
        this.f8037x.setValue(str);
        t tVar = (t) this.f8022h;
        tVar.getClass();
        Flow flowM227catch = FlowKt.m227catch(FlowKt.flow(new i(tVar, str, null)), new j(null));
        gi.k.k(flowM227catch, "null cannot be cast to non-null type kotlinx.coroutines.flow.Flow<com.honeyspace.ui.common.Outcome<com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem>>");
        FlowKt.launchIn(FlowKt.onEach(flowM227catch, new sk.e(this, null)), ViewModelKt.getViewModelScope(this));
    }
}
