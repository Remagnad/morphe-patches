package fd;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.StackedWidgetCallback;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager;
import com.honeyspace.ui.common.intelligentPlatform.SmartSuggestionsHelper;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditTabLayout;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetSharedViewModel;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import ka.r1;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends HoneyPot implements Scrollable, KeyEventActionReceiver {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f11139e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyAppWidgetHostHolder f11140h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WidgetSizeUtil f11141i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final IntelligentPlatformManager f11142j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PreferenceDataSource f11143k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final VibratorUtil f11144l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final GlobalSettingsDataSource f11145m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final SALogging f11146n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11147o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ViewModelLazy f11148p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ViewModelLazy f11149q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public bd.c f11150r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public bd.e f11151s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public d0 f11152t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableSharedFlow f11153u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public k f11154v;
    public final boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public HoneyAppWidgetHost f11155x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public v0(Context context, HoneySharedData honeySharedData, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder, WidgetSizeUtil widgetSizeUtil, IntelligentPlatformManager intelligentPlatformManager, PreferenceDataSource preferenceDataSource, VibratorUtil vibratorUtil, GlobalSettingsDataSource globalSettingsDataSource, SALogging sALogging) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyAppWidgetHostHolder, "appWidgetHostHolder");
        gi.k.m(widgetSizeUtil, "widgetSizeUtil");
        gi.k.m(intelligentPlatformManager, "intelligentPlatformManager");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(sALogging, "saLogging");
        this.f11139e = honeySharedData;
        this.f11140h = honeyAppWidgetHostHolder;
        this.f11141i = widgetSizeUtil;
        this.f11142j = intelligentPlatformManager;
        this.f11143k = preferenceDataSource;
        this.f11144l = vibratorUtil;
        this.f11145m = globalSettingsDataSource;
        this.f11146n = sALogging;
        this.f11147o = android.support.v4.media.e.l("StackedWidgetPot@", hashCode());
        this.f11148p = new ViewModelLazy(kotlin.jvm.internal.a0.a(StackedWidgetViewModel.class), new r9.l(this, 16), new t0(this), null, 8, null);
        this.f11149q = new ViewModelLazy(kotlin.jvm.internal.a0.a(StackedWidgetSharedViewModel.class), new r1(this, 4), new s0(this), null, 8, null);
        this.f11153u = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.w = android.support.v4.media.e.i(context) == 1;
    }

    public static final void a(v0 v0Var, IntelligentPlatformManager intelligentPlatformManager) {
        cd.g gVar = v0Var.e().f7146s;
        if (gVar != null) {
            if (gVar.f4549e && gi.k.d(v0Var.e().f7136k0.getValue(), Boolean.TRUE)) {
                return;
            }
            intelligentPlatformManager.disableAndUnsubscribeWidgetFocus(v0Var.getHoneyData().getId());
        }
    }

    public static final void b(v0 v0Var) {
        bd.e eVar = v0Var.f11151s;
        if (eVar != null) {
            k1 adapter = eVar.f3765j.getAdapter();
            gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditAdapter");
            ((h) adapter).d(v0Var.e().f7150x, v0Var.e().f7146s);
        }
    }

    public final void c(IntelligentPlatformManager intelligentPlatformManager) {
        cd.g gVar = e().f7146s;
        if (gVar == null || !gVar.f4549e || gi.k.d(e().f7136k0.getValue(), Boolean.FALSE)) {
            return;
        }
        ArrayList arrayListK = e().k();
        if (!arrayListK.isEmpty()) {
            ArrayList<ComponentName> arrayList = new ArrayList<>();
            arrayList.addAll(arrayListK);
            intelligentPlatformManager.enableAndSubscribeWidgetFocus(getHoneyData().getId(), arrayList);
        }
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void cancelScroll() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        bd.c cVar = this.f11150r;
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.updateCurrentPageScroll();
        stackedWidgetFastRecyclerView.f7117s.cancel();
        stackedWidgetFastRecyclerView.f7118t.cancel();
        stackedWidgetFastRecyclerView.getFrViewModel().updateIndicatorAlpha(0.0f);
        stackedWidgetFastRecyclerView.g();
        stackedWidgetFastRecyclerView.h();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        StackedWidgetEditTabLayout stackedWidgetEditTabLayout;
        gi.k.m(honeyState, "honeyState");
        StackedWidgetViewModel stackedWidgetViewModelE = e();
        stackedWidgetViewModelE.getClass();
        if (gi.k.d(honeyState, HomeScreen.EditStackWidgetList.INSTANCE)) {
            stackedWidgetViewModelE.E.setValue(Float.valueOf(ExtensionFloat.INSTANCE.comp(f10)));
        }
        bd.e eVar = this.f11151s;
        if (eVar == null || (stackedWidgetEditTabLayout = eVar.f3764i) == null) {
            return;
        }
        stackedWidgetEditTabLayout.invalidate();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        Object obj;
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        Flow flowOnEach5;
        Flow flowOnEach6;
        Flow flowOnEach7;
        HoneyData honeyData;
        Bundle bundleData;
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId());
        Honey root = getRoot();
        HoneyPot honeyPot = root instanceof HoneyPot ? (HoneyPot) root : null;
        int i6 = 1;
        int i10 = 0;
        boolean z2 = (honeyPot == null || (honeyData = honeyPot.getHoneyData()) == null || (bundleData = honeyData.getBundleData()) == null || !bundleData.getBoolean(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW)) ? false : true;
        HoneyAppWidgetHostHolder honeyAppWidgetHostHolder = this.f11140h;
        HoneyAppWidgetHost honeyAppWidgetHostCreatePreviewHost = z2 ? honeyAppWidgetHostHolder.createPreviewHost() : honeyAppWidgetHostHolder.getCurrentHost();
        gi.k.m(honeyAppWidgetHostCreatePreviewHost, "<set-?>");
        this.f11155x = honeyAppWidgetHostCreatePreviewHost;
        bd.c cVar = (bd.c) DataBindingUtil.inflate(getLayoutInflater(), R.layout.stacked_widget_container, null, false);
        this.f11150r = cVar;
        StackedWidgetContainer stackedWidgetContainer = cVar.f3755e;
        stackedWidgetContainer.setItemId(getHoneyData().getId());
        stackedWidgetContainer.setContainerItemId(getHoneyData().getId());
        WidgetSizeUtil widgetSizeUtil = this.f11141i;
        stackedWidgetContainer.setWidgetSizeUtil(widgetSizeUtil);
        List<Object> data = getHoneyData().getData();
        if (data != null) {
            obj = null;
            for (Object obj2 : data) {
                if (obj2 instanceof StackedWidgetCallback) {
                    obj = obj2;
                }
            }
        } else {
            obj = null;
        }
        StackedWidgetViewModel stackedWidgetViewModelE = e();
        stackedWidgetViewModelE.f7122a0 = (StackedWidgetCallback) obj;
        int id2 = getHoneyData().getId();
        stackedWidgetViewModelE.f7145r = id2;
        stackedWidgetViewModelE.f7151y.setValue(Boolean.FALSE);
        ad.e eVar = (ad.e) stackedWidgetViewModelE.f7129h;
        eVar.getClass();
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new ad.a(eVar, id2, null)), new ad.b(null)), new hd.i(stackedWidgetViewModelE, id2, null)), ViewModelKt.getViewModelScope(stackedWidgetViewModelE));
        LogTagBuildersKt.info(stackedWidgetViewModelE, "load() stackedWidgetId=" + id2);
        stackedWidgetViewModelE.w.clear();
        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new ad.c(eVar, id2, null)), new ad.d(null)), new hd.h(stackedWidgetViewModelE, id2, null)), ViewModelKt.getViewModelScope(stackedWidgetViewModelE));
        PreferenceDataSource preferenceDataSource = this.f11143k;
        preferenceDataSource.getWorkspaceCellX().getValue().intValue();
        preferenceDataSource.getWorkspaceCellY().getValue().intValue();
        Context context = getContext();
        gi.k.m(context, "context");
        stackedWidgetViewModelE.f7148u.setValue(new cd.c(context, ModelFeature.Companion.isTabletModel() ? cd.b.TABLET : cd.b.PHONE));
        stackedWidgetViewModelE.f7143p = this;
        MutableSharedFlow mutableSharedFlow = this.f11153u;
        gi.k.m(mutableSharedFlow, "<set-?>");
        stackedWidgetViewModelE.f7142o = mutableSharedFlow;
        HoneyAppWidgetHost honeyAppWidgetHost = this.f11155x;
        if (honeyAppWidgetHost == null) {
            gi.k.Z("appWidgetHost");
            throw null;
        }
        stackedWidgetViewModelE.f7144q = honeyAppWidgetHost;
        stackedWidgetViewModelE.f7130h0 = new v(1, this);
        if (d().f7120h == getHoneyData().getId() && d().f7121i != null) {
            stackedWidgetViewModelE.f7132i0 = d().f7121i;
            d().f7121i = null;
        }
        cVar.d(stackedWidgetViewModelE);
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = cVar.f3756h;
        cVar.c(stackedWidgetFastRecyclerView.getFrViewModel());
        cVar.setLifecycleOwner(this);
        Context context2 = getContext();
        HoneyAppWidgetHost honeyAppWidgetHost2 = this.f11155x;
        if (honeyAppWidgetHost2 == null) {
            gi.k.Z("appWidgetHost");
            throw null;
        }
        b bVar = new b(context2, honeyAppWidgetHost2, widgetSizeUtil, e());
        stackedWidgetFastRecyclerView.setAdapter(bVar);
        HoneySharedData honeySharedData = this.f11139e;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "EditStackedWidget");
        if (event != null && (flowOnEach7 = FlowKt.onEach(event, new p0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach7, getHoneyPotScope());
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "AddToStackedWidget");
        if (event2 != null && (flowOnEach6 = FlowKt.onEach(event2, new k0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach6, getHoneyPotScope());
        }
        FlowKt.launchIn(FlowKt.onEach(mutableSharedFlow, new i0(this, null)), getHoneyPotScope());
        MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "AddWidgetAndShortcut");
        if (event3 != null && (flowOnEach5 = FlowKt.onEach(event3, new j0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach5, getHoneyPotScope());
        }
        MutableSharedFlow event4 = HoneySharedDataKt.getEvent(honeySharedData, "UpdateStackedWidget");
        if (event4 != null && (flowOnEach4 = FlowKt.onEach(event4, new r0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach4, getHoneyPotScope());
        }
        MutableSharedFlow event5 = HoneySharedDataKt.getEvent(honeySharedData, "DoAutoRotation");
        if (event5 != null && (flowOnEach3 = FlowKt.onEach(event5, new n0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
        }
        MutableSharedFlow event6 = HoneySharedDataKt.getEvent(honeySharedData, "AutoRotationSubscription");
        if (event6 != null && (flowOnEach2 = FlowKt.onEach(event6, new m0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
        }
        MutableSharedFlow event7 = HoneySharedDataKt.getEvent(honeySharedData, "CloseRecents");
        if (event7 != null && (flowOnEach = FlowKt.onEach(event7, new q0(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, getHoneyPotScope());
        }
        FlowKt.launchIn(FlowKt.onEach(e().Y, new l0(this, null)), getHoneyPotScope());
        stackedWidgetFastRecyclerView.getFrViewModel().setState(6);
        stackedWidgetFastRecyclerView.getFrViewModel().updateIndicatorAlpha(0.0f);
        c(this.f11142j);
        e().f7152z.observe(this, new com.honeyspace.ui.common.d(9, new a2.c(24, this, bVar)));
        if (!e().V.hasObservers()) {
            e().V.observe(this, new com.honeyspace.ui.common.d(10, new g0(this, i10)));
        }
        if (!e().X.hasObservers()) {
            e().X.observe(this, new com.honeyspace.ui.common.d(11, new g0(this, i6)));
        }
        if (!e().f7136k0.hasObservers()) {
            e().f7136k0.observe(this, new com.honeyspace.ui.common.d(12, new g0(this, 2)));
        }
        if (!e().D.hasObservers()) {
            e().D.observe(this, new com.honeyspace.ui.common.d(13, new h0(this)));
        }
        View root2 = cVar.getRoot();
        gi.k.l(root2, "root");
        return root2;
    }

    public final StackedWidgetSharedViewModel d() {
        return (StackedWidgetSharedViewModel) this.f11149q.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        gi.k.m(honeyState, "honeyState");
        bd.e eVar = this.f11151s;
        if (eVar != null) {
            LogTagBuildersKt.info(this, "doOnStateChangeEnd itemId=" + getHoneyData().getId() + ", honeyState:" + honeyState);
            if (this.f11154v != null) {
                boolean zD = gi.k.d(honeyState, HomeScreen.StackedWidgetEdit.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.EditStackWidgetList.INSTANCE);
                ViewPager2 viewPager2 = eVar.f3765j;
                if (!zD) {
                    if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Drag.INSTANCE)) {
                        eVar.getRoot().post(new com.honeyspace.ui.common.widget.a(7, this));
                        h(viewPager2.getCurrentItem(), 0);
                    }
                } else if (e().f7124c0) {
                    bd.c cVar = this.f11150r;
                    viewPager2.b((cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) ? 0 : stackedWidgetFastRecyclerView.getCurrentPage(), false);
                }
            }
        }
        StackedWidgetViewModel stackedWidgetViewModelE = e();
        stackedWidgetViewModelE.getClass();
        stackedWidgetViewModelE.f7147t = honeyState;
        stackedWidgetViewModelE.f7124c0 = false;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "honeyState");
        if (this.f11151s != null) {
            LogTagBuildersKt.info(this, "doOnStateChangeStart itemId=" + getHoneyData().getId());
            k kVar = this.f11154v;
            if (kVar != null) {
                if (!gi.k.d(honeyState, HomeScreen.StackedWidgetEdit.INSTANCE)) {
                    if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Drag.INSTANCE)) {
                        e().f(false);
                        kVar.a(honeyState, j10, false);
                    }
                } else {
                    if (e().f7124c0) {
                        LogTagBuildersKt.info(this, "id=" + getHoneyData().getId() + ", reopen stacked widget edit page");
                        return;
                    }
                    e().f(true);
                    kVar.a(honeyState, j10, true);
                }
                LogTagBuildersKt.info(kVar, "start Animation");
                Iterator it = kVar.f11088m.iterator();
                while (it.hasNext()) {
                    ((i) it.next()).getClass();
                }
            }
        }
    }

    public final StackedWidgetViewModel e() {
        return (StackedWidgetViewModel) this.f11148p.getValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void f(boolean z2) {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        LogTagBuildersKt.info(this, "openStackedWidgetEdit() itemId=" + getHoneyData().getId() + ", isReopen=" + z2);
        if (this.f11151s != null) {
            LogTagBuildersKt.info(this, "openStackedWidgetEdit skip itemId=" + getHoneyData().getId());
            return;
        }
        StackedWidgetSharedViewModel stackedWidgetSharedViewModelD = d();
        int i6 = e().f7145r;
        stackedWidgetSharedViewModelD.f7120h = i6;
        LogTagBuildersKt.info(stackedWidgetSharedViewModelD, "setEditInfo editOpenId=" + i6);
        StackedWidgetViewModel stackedWidgetViewModelE = e();
        Context context = getContext();
        stackedWidgetViewModelE.getClass();
        gi.k.m(context, "context");
        MutableLiveData mutableLiveData = stackedWidgetViewModelE.f7134j0;
        SmartSuggestionsHelper smartSuggestionsHelper = stackedWidgetViewModelE.f7137l;
        mutableLiveData.postValue(Boolean.valueOf(smartSuggestionsHelper.isSmartSuggestionsEnabled(context)));
        stackedWidgetViewModelE.f7138l0 = smartSuggestionsHelper.isSmartSuggestionsSupported(context);
        int i10 = 0;
        bd.e eVar = (bd.e) DataBindingUtil.inflate(getLayoutInflater(), R.layout.stacked_widget_edit_container, null, false);
        this.f11151s = eVar;
        eVar.c(e());
        eVar.setLifecycleOwner(this);
        h hVar = new h(getContext(), this, this.f11140h.getCurrentHost(), this.f11141i, e(), this.f11144l);
        StackedWidgetEditContainer stackedWidgetEditContainer = eVar.f3762e;
        gi.k.l(stackedWidgetEditContainer, "stackedWidgetEditContainer");
        ViewPager2 viewPager2 = eVar.f3765j;
        gi.k.l(viewPager2, "stackedWidgetEditViewPager");
        StackedWidgetEditTabLayout stackedWidgetEditTabLayout = eVar.f3764i;
        gi.k.l(stackedWidgetEditTabLayout, "stackedWidgetEditPageIndicator");
        int i11 = 1;
        y yVar = new y(stackedWidgetEditContainer, viewPager2, stackedWidgetEditTabLayout, getHoneyPotScope(), getHoneyScreenManager(), this.f11139e, e(), this.w, new f0(0, this), new f0(1, this));
        yVar.w = hVar;
        hVar.f11067q = yVar;
        hVar.setHasStableIds(true);
        StackedWidgetViewModel stackedWidgetViewModelE2 = e();
        bd.c cVar = this.f11150r;
        this.f11154v = new k(stackedWidgetViewModelE2, cVar != null ? cVar.f3755e : null, viewPager2, yVar, this.w);
        viewPager2.setAdapter(hVar);
        stackedWidgetEditContainer.setOnDragListener(new hc.s0(i11, yVar));
        d0 d0Var = new d0(i10, hVar, this);
        e().B.observe(this, d0Var);
        this.f11152t = d0Var;
        k1 adapter = viewPager2.getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditAdapter");
        ((h) adapter).d(e().f7150x, e().f7146s);
        HomeScreen.StackedWidgetEdit stackedWidgetEdit = HomeScreen.StackedWidgetEdit.INSTANCE;
        i(stackedWidgetEdit);
        stackedWidgetEditTabLayout.setImportantForAccessibility(2);
        viewPager2.setImportantForAccessibility(2);
        new z6.n(stackedWidgetEditTabLayout, viewPager2, new e0(this)).a();
        ((List) viewPager2.f3600i.f24653b).add(new o0(eVar, yVar, this, hVar));
        viewPager2.setOrientation(0);
        viewPager2.setOffscreenPageLimit(7);
        viewPager2.getChildAt(0).setOverScrollMode(2);
        if (z2) {
            viewPager2.setPageTransformer(new e0(this));
        } else {
            Integer num = (Integer) this.f11145m.get(GlobalSettingKeys.INSTANCE.getREMOVE_ANIMATIONS()).getValue();
            if (num != null && num.intValue() == 0) {
                viewPager2.post(new f.e(29, eVar, this));
            } else {
                bd.c cVar2 = this.f11150r;
                viewPager2.b((cVar2 == null || (stackedWidgetFastRecyclerView = cVar2.f3756h) == null) ? 0 : stackedWidgetFastRecyclerView.getCurrentPage(), false);
            }
        }
        View root = eVar.getRoot();
        Honey root2 = getRoot();
        gi.k.k(root2, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
        View rootView = ((HoneyPot) root2).getRootView();
        if (rootView != null) {
            gi.k.l(root, "root");
            ViewExtensionKt.addView(rootView, root, new FrameLayout.LayoutParams(-1, -1));
        }
        StackedWidgetViewModel stackedWidgetViewModelE3 = e();
        if (!z2) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(stackedWidgetViewModelE3.f7131i, stackedWidgetEdit, 0.0f, false, false, false, false, false, 450L, 0.0f, 382, null);
            return;
        }
        stackedWidgetViewModelE3.f7123b0 = true;
        stackedWidgetViewModelE3.f7124c0 = true;
        MutableLiveData mutableLiveData2 = stackedWidgetViewModelE3.G;
        Float f10 = (Float) mutableLiveData2.getValue();
        stackedWidgetViewModelE3.f7125d0 = f10 == null ? stackedWidgetViewModelE3.f7125d0 : f10.floatValue();
        stackedWidgetViewModelE3.E.setValue(Float.valueOf(1.0f));
        mutableLiveData2.setValue(Float.valueOf(1.0f));
        stackedWidgetViewModelE3.K.setValue(Float.valueOf(1.0f));
        stackedWidgetViewModelE3.I.setValue(Float.valueOf(1.0f));
        stackedWidgetViewModelE3.M.setValue(Float.valueOf(1.0f));
        stackedWidgetViewModelE3.O.setValue(Float.valueOf(1.0f));
    }

    public final void g() {
        bd.e eVar = this.f11151s;
        if (eVar != null) {
            LogTagBuildersKt.info(this, "removeStackedWidgetEditFromParent itemId=" + getHoneyData().getId());
            StackedWidgetEditContainer stackedWidgetEditContainer = eVar.f3762e;
            gi.k.l(stackedWidgetEditContainer, "it.stackedWidgetEditContainer");
            ViewExtensionKt.removeFromParent(stackedWidgetEditContainer);
            d0 d0Var = this.f11152t;
            if (d0Var != null) {
                e().f7152z.removeObserver(d0Var);
                e().B.removeObserver(d0Var);
            }
            this.f11152t = null;
            this.f11154v = null;
            this.f11151s = null;
            ViewPager2 viewPager2 = eVar.f3765j;
            k1 adapter = viewPager2.getAdapter();
            h hVar = adapter instanceof h ? (h) adapter : null;
            if (hVar != null) {
                hVar.f11067q = null;
            }
            viewPager2.setAdapter(null);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final HoneyData getData() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        if (e().f7150x.isEmpty()) {
            LogTagBuildersKt.warn(this, "childItems is empty");
            return new HoneyData(0, null, null, null, 15, null);
        }
        Bundle bundle = new Bundle();
        bd.c cVar = this.f11150r;
        if (cVar != null && (stackedWidgetFastRecyclerView = cVar.f3756h) != null) {
            int currentPage = stackedWidgetFastRecyclerView.getCurrentPage();
            int i6 = ((cd.e) e().f7150x.get(currentPage)).f4532a.f4536h;
            bundle.putInt(SharedDataConstants.CURRENT_STACKED_WIDGET_ID, i6);
            AppWidgetProviderInfo appWidgetInfo = AppWidgetManager.getInstance(getContext()).getAppWidgetInfo(i6);
            String strLoadLabel = appWidgetInfo != null ? appWidgetInfo.loadLabel(getContext().getPackageManager()) : null;
            if (strLoadLabel == null) {
                strLoadLabel = "";
            }
            bundle.putString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY, strLoadLabel);
            bundle.putString("component", ((cd.e) e().f7150x.get(currentPage)).f4532a.f4537i);
        }
        ArrayList<String> arrayList = new ArrayList<>();
        Iterator it = e().f7150x.iterator();
        while (it.hasNext()) {
            arrayList.add(((cd.e) it.next()).f4532a.f4537i);
        }
        bundle.putStringArrayList(SharedDataConstants.STACKED_WIDGET_CHILDREN_COMPONENT_KEY, arrayList);
        return new HoneyData(0, null, bundle, null, 11, null);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f11147o;
    }

    public final void h(int i6, int i10) {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView2;
        FastRecyclerViewModel frViewModel;
        bd.c cVar = this.f11150r;
        if (cVar != null && (stackedWidgetFastRecyclerView2 = cVar.f3756h) != null && (frViewModel = stackedWidgetFastRecyclerView2.getFrViewModel()) != null) {
            frViewModel.updateCurrentPage(i6);
        }
        bd.c cVar2 = this.f11150r;
        if (cVar2 == null || (stackedWidgetFastRecyclerView = cVar2.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.snapToPage(i6, i10);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void handleActivityResult(ActivityResultInfo activityResultInfo) {
        gi.k.m(activityResultInfo, "activityResultInfo");
        e().s(activityResultInfo);
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void hideIndicator() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        bd.c cVar = this.f11150r;
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.d();
    }

    public final void i(HomeScreen homeScreen) {
        bd.c cVar = this.f11150r;
        if (cVar != null) {
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = cVar.f3756h.getAdapter();
            gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter");
            gi.k.m(homeScreen, "state");
            ((b) adapter).f11033n = homeScreen;
        }
        bd.e eVar = this.f11151s;
        if (eVar != null) {
            k1 adapter2 = eVar.f3765j.getAdapter();
            gi.k.k(adapter2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditAdapter");
            gi.k.m(homeScreen, "state");
            ((h) adapter2).f11066p = homeScreen;
        }
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isChildItemScrolling() {
        return Scrollable.DefaultImpls.isChildItemScrolling(this);
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isScrolling() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        bd.c cVar = this.f11150r;
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return false;
        }
        return stackedWidgetFastRecyclerView.isPageScrolling() || stackedWidgetFastRecyclerView.isScrollingForLooping();
    }

    public final Job j() {
        return BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new u0(this, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        ViewPager2 viewPager2;
        if (d().f7120h == getHoneyData().getId()) {
            if (e().f7123b0) {
                d().f7121i = e().f7132i0;
            } else {
                LogTagBuildersKt.info(this, "id=" + getHoneyData().getId() + ", clearEditInfo()");
                d().clear();
            }
        }
        e().V.removeObservers(this);
        e().X.removeObservers(this);
        e().D.removeObservers(this);
        e().f7136k0.removeObservers(this);
        super.onDestroy();
        bd.e eVar = this.f11151s;
        if (eVar != null && (viewPager2 = eVar.f3765j) != null) {
            e().updateCurrentPage(viewPager2.getCurrentItem());
            int id2 = getHoneyData().getId();
            cd.g gVar = e().f7146s;
            LogTagBuildersKt.info(this, "saveCurrentPageIndexForEdit. Id=" + id2 + ", current page=" + (gVar != null ? Integer.valueOf(gVar.f4550f) : null));
        }
        g();
        if (e().f7150x.isEmpty()) {
            this.f11142j.disableAndUnsubscribeWidgetFocus(getHoneyData().getId());
        }
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onHomeKeyClick() {
        e().e("onHomeKeyClick");
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onSearchKeyClick() {
        KeyEventActionReceiver.DefaultImpls.onSearchKeyClick(this);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUiModeUpdated() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        bd.c cVar = this.f11150r;
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.f7111m = stackedWidgetFastRecyclerView.getResources().getColor(R.color.stacked_widget_scroll_bg_color, null);
        TypedValue typedValue = new TypedValue();
        stackedWidgetFastRecyclerView.getResources().getValue(R.integer.stacked_widget_scroll_bg_alpha, typedValue, true);
        stackedWidgetFastRecyclerView.f7112n = typedValue.getFloat();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void showAndHideIndicator() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        bd.c cVar = this.f11150r;
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.e();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void showIndicator() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        bd.c cVar = this.f11150r;
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.f();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void skipScroll() {
        Scrollable.DefaultImpls.skipScroll(this);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        List<Object> data = honeyData.getData();
        if (data == null || !data.isEmpty()) {
            return;
        }
        LogTagBuildersKt.info(this, "updateData itemId=" + honeyData.getId());
        StackedWidgetViewModel stackedWidgetViewModelE = e();
        MutableLiveData mutableLiveData = stackedWidgetViewModelE.W;
        mutableLiveData.setValue(Boolean.TRUE);
        ArrayList<cd.e> arrayList = stackedWidgetViewModelE.w;
        for (cd.e eVar : arrayList) {
            LogTagBuildersKt.info(stackedWidgetViewModelE, "Id=" + stackedWidgetViewModelE.f7145r + ", deleteAllChildren appWidgetId = " + eVar.f4532a.f4536h);
            HoneyAppWidgetHost honeyAppWidgetHostI = stackedWidgetViewModelE.i();
            cd.f fVar = eVar.f4532a;
            honeyAppWidgetHostI.deleteAppWidgetId(fVar.f4536h, "by stack widget deleteAllChildren");
            ((ad.e) stackedWidgetViewModelE.f7129h).a(fVar, "by user deleteAllChildren");
        }
        arrayList.clear();
        mutableLiveData.setValue(Boolean.FALSE);
    }
}
