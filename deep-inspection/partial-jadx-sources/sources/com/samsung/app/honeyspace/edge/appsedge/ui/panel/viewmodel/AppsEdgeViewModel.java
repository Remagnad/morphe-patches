package com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel;

import android.content.Context;
import android.content.res.Resources;
import android.support.v4.media.e;
import androidx.databinding.ObservableField;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dj.f;
import dj.g;
import dj.l;
import dj.y;
import gi.b;
import gi.m;
import hj.w;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import jj.q;
import jj.s;
import jj.t;
import ki.c;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import pf.a1;
import pi.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsEdgeViewModel extends ViewModel implements LogTag {
    public final StateFlow A;
    public final MutableStateFlow B;
    public final StateFlow C;
    public final MutableStateFlow D;
    public final MutableStateFlow E;
    public final MutableLiveData F;
    public final MutableLiveData G;
    public final MutableLiveData H;
    public final MutableStateFlow I;
    public final StateFlow J;
    public final MutableStateFlow K;
    public final StateFlow L;
    public final ObservableField M;
    public final ObservableField N;
    public final Flow O;
    public final MutableSharedFlow P;
    public final MutableSharedFlow Q;
    public final MutableStateFlow R;
    public final MutableStateFlow S;
    public final ArrayList T;
    public final ArrayList U;
    public a V;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7767e;

    @Inject
    public FolderStyle folderStyle;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final fj.a f7768h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f7769i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final wi.a f7770j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final m f7771k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final b f7772l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final gi.a f7773m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneySharedData f7774n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final li.a f7775o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final k f7776p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final PackageEventOperator f7777q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final HoneySystemSource f7778r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final CoroutineDispatcher f7779s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final CoroutineDispatcher f7780t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableStateFlow f7781u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public w f7782v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableStateFlow f7783x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final StateFlow f7784y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableStateFlow f7785z;

    @Inject
    public AppsEdgeViewModel(@ApplicationContext Context context, fj.a aVar, GlobalSettingsDataSource globalSettingsDataSource, wi.a aVar2, m mVar, b bVar, gi.a aVar3, HoneySharedData honeySharedData, li.a aVar4, k kVar, PackageEventOperator<AppsEdgeItem> packageEventOperator, HoneySystemSource honeySystemSource, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, BroadcastDispatcher broadcastDispatcher) {
        gi.k.m(context, "context");
        gi.k.m(aVar, "appsEdgeRepository");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(aVar2, "preferencesHelper");
        gi.k.m(mVar, "client");
        gi.k.m(bVar, "broadCaster");
        gi.k.m(aVar3, "appLauncher");
        gi.k.m(honeySharedData, "sharedData");
        gi.k.m(aVar4, "multiWindowGuideViewController");
        gi.k.m(kVar, "settingUtils");
        gi.k.m(packageEventOperator, "packageEventOperator");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(coroutineDispatcher2, "defaultDispatcher");
        gi.k.m(broadcastDispatcher, "broadcastDispatcher");
        this.f7767e = context;
        this.f7768h = aVar;
        this.f7769i = globalSettingsDataSource;
        this.f7770j = aVar2;
        this.f7771k = mVar;
        this.f7772l = bVar;
        this.f7773m = aVar3;
        this.f7774n = honeySharedData;
        this.f7775o = aVar4;
        this.f7776p = kVar;
        this.f7777q = packageEventOperator;
        this.f7778r = honeySystemSource;
        this.f7779s = coroutineDispatcher;
        this.f7780t = coroutineDispatcher2;
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.USER_REMOVED"), new jj.a(this, null)), ViewModelKt.getViewModelScope(this));
        Boolean bool = Boolean.TRUE;
        this.f7781u = StateFlowKt.MutableStateFlow(bool);
        this.w = new MutableLiveData(f(this, 0, false, 0, 0.0f, 31));
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(1);
        this.f7783x = MutableStateFlow;
        this.f7784y = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(new ni.b());
        this.f7785z = MutableStateFlow2;
        this.A = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(Integer.valueOf(context.getResources().getDimensionPixelSize(R.dimen.edge_panel_margin_top)));
        this.B = MutableStateFlow3;
        this.C = FlowKt.asStateFlow(MutableStateFlow3);
        MutableStateFlow MutableStateFlow4 = StateFlowKt.MutableStateFlow(Integer.valueOf(b(1)));
        this.D = MutableStateFlow4;
        this.E = MutableStateFlow4;
        MutableLiveData mutableLiveData = new MutableLiveData(bool);
        this.F = mutableLiveData;
        this.G = mutableLiveData;
        this.H = new MutableLiveData(Boolean.FALSE);
        MutableStateFlow MutableStateFlow5 = StateFlowKt.MutableStateFlow(new ArrayList());
        this.I = MutableStateFlow5;
        this.J = FlowKt.asStateFlow(MutableStateFlow5);
        MutableStateFlow MutableStateFlow6 = StateFlowKt.MutableStateFlow(new ArrayList());
        this.K = MutableStateFlow6;
        this.L = FlowKt.asStateFlow(MutableStateFlow6);
        ObservableField observableField = new ObservableField();
        this.M = observableField;
        this.N = observableField;
        this.O = FlowKt.m227catch(FlowKt.flow(new f((y) aVar, null)), new g(null));
        this.P = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.Q = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.R = StateFlowKt.MutableStateFlow(bool);
        this.S = StateFlowKt.MutableStateFlow(bool);
        this.T = new ArrayList();
        this.U = new ArrayList();
        this.V = a1.f20008i;
    }

    public static IconStyle f(AppsEdgeViewModel appsEdgeViewModel, int i6, boolean z2, int i10, float f10, int i11) {
        int i12 = (i11 & 1) != 0 ? 150 : i6;
        boolean z3 = (i11 & 2) != 0 ? false : z2;
        int i13 = (i11 & 4) != 0 ? 2 : i10;
        float f11 = (i11 & 8) != 0 ? 12.5f : f10;
        int color = (i11 & 16) != 0 ? appsEdgeViewModel.f7767e.getResources().getColor(R.color.edge_panel_icon_text_color, null) : 0;
        appsEdgeViewModel.getClass();
        return new IconStyle(i12, z3, 0, i13, color, 0, f11, !((Boolean) appsEdgeViewModel.f7781u.getValue()).booleanValue(), 0.0f, 0.0f, 0.0f, 0, null, false, false, 24356, null);
    }

    public final void a(int i6, int i10, AppsEdgeItem appsEdgeItem) {
        StringBuilder sbS = e.s("addItemToFolder : ", i6, " -> ", i10, " item=");
        sbS.append(appsEdgeItem);
        LogTagBuildersKt.debug(this, sbS.toString());
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7779s, null, new jj.b(this, i6, i10, appsEdgeItem, null), 2, null);
    }

    public final int b(int i6) {
        if (i6 == 1) {
            return 0;
        }
        int iK = k();
        Context context = this.f7767e;
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.edge_panel_all_apps_button_image_width);
        return ((int) context.getResources().getFraction(R.fraction.edge_panel_space_between_menu_buttons, iK - (dimensionPixelSize * 2), 1)) - (context.getResources().getDimensionPixelSize(R.dimen.edge_panel_all_apps_ripple_size) - dimensionPixelSize);
    }

    public final MutableStateFlow c() {
        return this.R;
    }

    public final MutableStateFlow d() {
        return this.S;
    }

    public final int e() {
        MutableStateFlow mutableStateFlow = this.I;
        if (((List) mutableStateFlow.getValue()).size() == 1) {
            return 1;
        }
        Iterable iterable = (Iterable) mutableStateFlow.getValue();
        ArrayList arrayList = new ArrayList();
        for (Object obj : iterable) {
            if (!((AppsEdgeItem) obj).isEmpty()) {
                arrayList.add(obj);
            }
        }
        return arrayList.size();
    }

    public final int g() {
        Object value = this.f7769i.get(ki.a.f16545f).getValue();
        gi.k.j(value);
        return ((Number) value).intValue() == 1 ? 6 : 8;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return e.r("AppsEdge", ((Boolean) this.f7781u.getValue()).booleanValue() ? "Panel" : "Setting", ".ViewModel");
    }

    public final a h() {
        return this.V;
    }

    public final int i() {
        return this.f7776p.a(this.f7767e.getResources().getDimensionPixelSize(R.dimen.edge_panel_height), !((Boolean) this.f7781u.getValue()).booleanValue());
    }

    public final float j() {
        if (((Boolean) this.f7781u.getValue()).booleanValue()) {
            return this.f7776p.b();
        }
        return 1.0f;
    }

    public final int k() {
        boolean z2 = !((Boolean) this.f7781u.getValue()).booleanValue();
        Context context = this.f7767e;
        int iC = this.f7776p.c((int) context.getResources().getFraction(R.fraction.apps_panel_width_by_panel_height, i(), 1), z2);
        return ((Number) this.f7784y.getValue()).intValue() == 1 ? (int) context.getResources().getFraction(R.fraction.panel_single_column_width, iC, 1) : iC;
    }

    public final int l(boolean z2) {
        return this.f7776p.c(this.f7767e.getResources().getDimensionPixelSize(R.dimen.edge_panel_width), z2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int m(int i6) {
        T value = this.F.getValue();
        gi.k.j(value);
        if (((Boolean) value).booleanValue()) {
            return r(i6) ? 3 : 2;
        }
        return 0;
    }

    public final MutableLiveData n() {
        return this.G;
    }

    public final int o() {
        int iE = e();
        int iM = m(iE);
        boolean zR = r(iE);
        MutableStateFlow mutableStateFlow = this.f7781u;
        if (!zR) {
            if (!((Boolean) mutableStateFlow.getValue()).booleanValue()) {
                iE++;
            }
            iE = (iE % 2) + (iE / 2);
        } else if (!((Boolean) mutableStateFlow.getValue()).booleanValue()) {
            iE++;
        }
        int i6 = iM + iE;
        if (i6 == 0) {
            return 1;
        }
        return Math.min(i6, g());
    }

    public final int p() {
        int iE;
        int i6;
        int iO = o();
        if (InputMethodManagerHelper.INSTANCE.isKeyboardOpen(this.f7767e)) {
            iO /= 3;
        }
        MutableStateFlow mutableStateFlow = this.f7783x;
        int iIntValue = ((Number) mutableStateFlow.getValue()).intValue();
        StateFlow stateFlow = this.A;
        int i10 = iIntValue == 1 ? ((ni.b) stateFlow.getValue()).f18218b * 3 : ((ni.b) stateFlow.getValue()).f18218b * 2;
        if (((Number) mutableStateFlow.getValue()).intValue() == 1) {
            iE = e();
            i6 = ((ni.b) stateFlow.getValue()).f18218b;
        } else {
            iE = e() / 2;
            i6 = ((ni.b) stateFlow.getValue()).f18218b;
        }
        return ((iE * i6) + i10) - ((iO - 1) * ((ni.b) stateFlow.getValue()).f18218b);
    }

    public final boolean q() {
        MutableStateFlow mutableStateFlow = this.I;
        return ((List) mutableStateFlow.getValue()).size() == 1 && ((AppsEdgeItem) ((List) mutableStateFlow.getValue()).get(0)).isEmpty();
    }

    public final boolean r(int i6) {
        SettingsKey settingsKey = ki.a.f16540a;
        SettingsKey settingsKey2 = ki.a.f16545f;
        GlobalSettingsDataSource globalSettingsDataSource = this.f7769i;
        Integer num = (Integer) globalSettingsDataSource.get(settingsKey2).getValue();
        boolean z2 = num != null && num.intValue() == 1;
        Integer num2 = (Integer) globalSettingsDataSource.get(ki.a.f16547h).getValue();
        if (num2 != null && num2.intValue() == 1) {
            if (z2) {
                if (i6 > 3) {
                    return false;
                }
            } else if (i6 > 5) {
                return false;
            }
        } else if (z2) {
            if (i6 > 6) {
                return false;
            }
        } else if (i6 > 8) {
            return false;
        }
        return true;
    }

    public final void s() {
        y yVar = (y) this.f7768h;
        yVar.getClass();
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new l(yVar, null)), new dj.m(null)), new q(this, null)), ViewModelKt.getViewModelScope(this));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0026  */
    public final void t() {
        String str;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new s(this, null), 3, null);
        SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
        if (ModelFeature.Companion.isFoldModel()) {
            boolean z2 = c.f16551a;
            if (ki.b.a()) {
                str = "EG_201_S1";
            } else {
                str = "EG_201";
            }
        } else {
            str = "EG_201";
        }
        sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : "EG_2009", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
    }

    public final void u(List list) {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new t(this, list, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0071  */
    public final void v() {
        String str;
        KeyguardManagerHelper keyguardManagerHelper = KeyguardManagerHelper.INSTANCE;
        Context context = this.f7767e;
        if (!keyguardManagerHelper.isKeyguardState(context) && ((Boolean) this.f7781u.getValue()).booleanValue()) {
            li.a aVar = this.f7775o;
            aVar.getClass();
            LogTagBuildersKt.info(aVar, "show()");
            if (aVar.f17106m == null || !aVar.f17105l) {
                aVar.f17104k = false;
            } else {
                mi.e eVar = aVar.f17101h;
                if (eVar.f17888f == null) {
                    eVar.f17888f = new mi.b(1);
                }
                mi.b bVar = eVar.f17888f;
                gi.k.j(bVar);
                bVar.invokeNormalMethod(aVar.f17106m, "show", null, new Object[0]);
                aVar.f17104k = true;
            }
            aVar.f17106m = null;
            if (aVar.f17104k) {
                this.f7772l.getClass();
                b.a(context);
                SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
                if (ModelFeature.Companion.isFoldModel()) {
                    boolean z2 = c.f16551a;
                    if (ki.b.a()) {
                        str = "EG_201_S1";
                    } else {
                        str = "EG_201";
                    }
                } else {
                    str = "EG_201";
                }
                String str2 = str;
                Integer num = (Integer) this.f7769i.get(ki.a.f16546g).getValue();
                sALoggingUtils.sendEvent(str2, (12 & 2) != 0 ? "" : "EG_2011", (12 & 4) == 0 ? (num != null && num.intValue() == 1 ? "Tap" : "Touch and hold").concat("-Drag&drop") : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
            }
        }
    }

    public final void w() {
        float fraction;
        Context context = this.f7767e;
        Resources resources = context.getResources();
        int iO = o();
        int iK = k();
        int fraction2 = (int) resources.getFraction(R.fraction.panel_divider_height, iK, 1);
        int fraction3 = ((int) resources.getFraction(R.fraction.divider_margin, iK, 1)) - ((int) resources.getFraction(R.fraction.apps_panel_side_padding_by_panel_width, iK, 1));
        SettingsKey settingsKey = ki.a.f16540a;
        Integer num = (Integer) this.f7769i.get(ki.a.f16545f).getValue();
        int i6 = 0;
        if (num != null && num.intValue() == 1) {
            Resources resources2 = context.getResources();
            int i10 = i();
            if (iO == 4) {
                fraction = resources2.getFraction(R.fraction.divider_with_label_and_recent_margin_4, i10, 1);
            } else if (iO == 5) {
                fraction = resources2.getFraction(R.fraction.divider_with_label_and_recent_margin_5, i10, 1);
            }
            i6 = (int) fraction;
        } else {
            Resources resources3 = context.getResources();
            int i11 = i();
            if (iO == 4) {
                fraction = resources3.getFraction(R.fraction.divider_with_recent_margin_4, i11, 1);
            } else if (iO == 5) {
                fraction = resources3.getFraction(R.fraction.divider_with_recent_margin_5, i11, 1);
            } else if (iO == 6) {
                fraction = resources3.getFraction(R.fraction.divider_with_recent_margin_6, i11, 1);
            } else if (iO == 7) {
                fraction = resources3.getFraction(R.fraction.divider_with_recent_margin_7, i11, 1);
            }
            i6 = (int) fraction;
        }
        int i12 = i6;
        this.M.set(new oi.a(fraction2, fraction3, fraction3, i12, i12));
    }

    public final void x(AppsEdgeItem appsEdgeItem) {
        gi.k.m(appsEdgeItem, ParserConstants.TAG_ITEM);
        IconItem item = appsEdgeItem.getItem();
        if (!(item instanceof FolderItem)) {
            DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
            if (deviceStatusSource == null) {
                gi.k.Z("deviceStatusSource");
                throw null;
            }
            boolean zIsCoverState = deviceStatusSource.isCoverState(true);
            gi.k.m(item, ParserConstants.TAG_ITEM);
            if ((item instanceof PairAppsItem) && ((PairAppsItem) item).getChildren().size() == 3) {
                if (zIsCoverState) {
                    item.getIconState().setValue(IconState.DISABLED);
                    return;
                } else {
                    item.getIconState().setValue(IconState.NONE);
                    return;
                }
            }
            return;
        }
        Map<IconItem, Integer> children = ((FolderItem) item).getChildren();
        ArrayList<IconItem> arrayList = new ArrayList(children.size());
        Iterator<Map.Entry<IconItem, Integer>> it = children.entrySet().iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getKey());
        }
        for (IconItem iconItem : arrayList) {
            DeviceStatusSource deviceStatusSource2 = this.deviceStatusSource;
            if (deviceStatusSource2 == null) {
                gi.k.Z("deviceStatusSource");
                throw null;
            }
            boolean zIsCoverState2 = deviceStatusSource2.isCoverState(true);
            gi.k.m(iconItem, ParserConstants.TAG_ITEM);
            if ((iconItem instanceof PairAppsItem) && ((PairAppsItem) iconItem).getChildren().size() == 3) {
                if (zIsCoverState2) {
                    iconItem.getIconState().setValue(IconState.DISABLED);
                } else {
                    iconItem.getIconState().setValue(IconState.NONE);
                }
            }
        }
    }

    public final void y(List list) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            x((AppsEdgeItem) it.next());
        }
    }

    /* JADX WARN: Code duplicated, block: B:52:0x0130  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void z() {
        int i6;
        int i10;
        LogTagBuildersKt.info(this, "updatePanelLayout");
        boolean zR = r(e());
        MutableStateFlow mutableStateFlow = this.f7783x;
        if (zR) {
            mutableStateFlow.setValue(1);
        } else {
            mutableStateFlow.setValue(2);
        }
        w();
        Context context = this.f7767e;
        Resources resources = context.getResources();
        int i11 = i();
        int iK = k();
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.edge_panel_menu_button_height);
        int iIntValue = ((Number) this.B.getValue()).intValue();
        T value = this.G.getValue();
        gi.k.j(value);
        if (((Boolean) value).booleanValue()) {
            ObservableField observableField = this.M;
            Object obj = observableField.get();
            gi.k.j(obj);
            Object obj2 = observableField.get();
            gi.k.j(obj2);
            i6 = (((oi.a) obj2).f19412d * 2) + ((oi.a) obj).f19409a;
        } else {
            i6 = 0;
        }
        int iG = (((i11 - iIntValue) - dimensionPixelSize) - i6) / g();
        int iIntValue2 = ((Number) mutableStateFlow.getValue()).intValue();
        Resources resources2 = context.getResources();
        int fraction = (int) (iIntValue2 == 1 ? resources2.getFraction(R.fraction.apps_icon_width_by_panel_width_when_single_column, iK, 1) : resources2.getFraction(R.fraction.apps_icon_width_by_panel_width, iK, 1));
        int iO = o();
        T value2 = this.H.getValue();
        gi.k.j(value2);
        boolean zBooleanValue = ((Boolean) value2).booleanValue();
        T value3 = this.F.getValue();
        gi.k.j(value3);
        boolean zBooleanValue2 = ((Boolean) value3).booleanValue();
        Resources resources3 = context.getResources();
        if (!zBooleanValue) {
            if (!zBooleanValue2) {
                switch (iO) {
                    case 2:
                        i10 = R.fraction.item_margin_2;
                        break;
                    case 3:
                        i10 = R.fraction.item_margin_3;
                        break;
                    case 4:
                        i10 = R.fraction.item_margin_4;
                        break;
                    case 5:
                        i10 = R.fraction.item_margin_5;
                        break;
                    case 6:
                        i10 = R.fraction.item_margin_6;
                        break;
                    case 7:
                        i10 = R.fraction.item_margin_7;
                        break;
                    default:
                        i10 = 0;
                        break;
                }
            } else if (iO == 4) {
                i10 = R.fraction.item_with_recent_margin_4;
            } else if (iO == 5) {
                i10 = R.fraction.item_with_recent_margin_5;
            } else if (iO == 6) {
                i10 = R.fraction.item_with_recent_margin_6;
            } else if (iO != 7) {
                i10 = 0;
            } else {
                i10 = R.fraction.item_with_recent_margin_7;
            }
        } else if (zBooleanValue2) {
            if (iO == 4) {
                i10 = R.fraction.item_with_label_and_recent_margin_4;
            } else if (iO != 5) {
                i10 = 0;
            } else {
                i10 = R.fraction.item_with_label_and_recent_margin_5;
            }
        } else if (iO == 2) {
            i10 = R.fraction.item_with_label_margin_2;
        } else if (iO == 3) {
            i10 = R.fraction.item_with_label_margin_3;
        } else if (iO != 4) {
            i10 = iO != 5 ? R.fraction.item_with_label_margin_default : R.fraction.item_with_label_margin_5;
        } else {
            i10 = R.fraction.item_with_label_margin_4;
        }
        int fraction2 = i10 == 0 ? 0 : (int) resources3.getFraction(i10, i11, 1);
        int iJ = zl.b.J(context, iK, ((Number) mutableStateFlow.getValue()).intValue());
        Object value4 = this.f7769i.get(ki.a.f16545f).getValue();
        gi.k.j(value4);
        int iIntValue3 = ((Number) value4).intValue();
        int i12 = resources.getConfiguration().orientation == 2 ? 1 : 2;
        float f10 = iG;
        float f11 = (iIntValue3 == 1 ? 0.7f : 0.9f) * f10;
        if (iJ > f11) {
            iJ = (int) f11;
            iG = (int) (f10 * 1.1f);
        }
        int i13 = iG;
        int i14 = iJ;
        this.f7785z.setValue(new ni.b(fraction, (fraction2 * 2) + i13));
        this.w.setValue(f(this, i14, iIntValue3 != 1, i12, ((Boolean) this.f7781u.getValue()).booleanValue() ? 12.5f : this.f7776p.b() * 12.5f, 16));
        this.D.setValue(Integer.valueOf(b(((Number) mutableStateFlow.getValue()).intValue())));
    }
}
