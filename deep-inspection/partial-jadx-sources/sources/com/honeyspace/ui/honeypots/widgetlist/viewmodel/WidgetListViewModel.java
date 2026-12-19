package com.honeyspace.ui.honeypots.widgetlist.viewmodel;

import android.content.ComponentName;
import android.content.Context;
import android.os.UserHandle;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import dagger.hilt.android.qualifiers.ApplicationContext;
import df.a;
import df.b;
import df.f;
import ff.d;
import ff.e;
import gi.k;
import hf.i;
import hf.j;
import hf.n;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Locale;
import javax.inject.Inject;
import jc.c0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetListViewModel extends ViewModel implements LogTag {
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableLiveData C;
    public final MutableStateFlow D;
    public final MutableStateFlow E;
    public d F;
    public int G;
    public int H;
    public boolean I;
    public final c J;
    public boolean K;
    public int L;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7426e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f7427h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyScreenManager f7428i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final OpenThemeDataSource f7429j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySharedData f7430k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final DeviceStatusSource f7431l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f7432m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public HoneyState f7433n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public WidgetListOption f7434o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f7435p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableStateFlow f7436q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableStateFlow f7437r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableStateFlow f7438s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableStateFlow f7439t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ArrayList f7440u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HashSet f7441v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f7442x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f7443y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f7444z;

    @Inject
    public WidgetListViewModel(@ApplicationContext Context context, e eVar, HoneyScreenManager honeyScreenManager, OpenThemeDataSource openThemeDataSource, HoneySharedData honeySharedData, HoneySpaceInfo honeySpaceInfo, DeviceStatusSource deviceStatusSource) {
        k.m(context, "context");
        k.m(eVar, "widgetListRepository");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(openThemeDataSource, "openThemeDataSource");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeySpaceInfo, "honeySpaceInfo");
        k.m(deviceStatusSource, "deviceStatusSource");
        this.f7426e = context;
        this.f7427h = eVar;
        this.f7428i = honeyScreenManager;
        this.f7429j = openThemeDataSource;
        this.f7430k = honeySharedData;
        this.f7431l = deviceStatusSource;
        this.f7432m = "WidgetListViewModel";
        this.f7433n = HomeScreen.WidgetList.INSTANCE;
        boolean zIsTabletModel = ModelFeature.Companion.isTabletModel();
        this.f7435p = zIsTabletModel;
        Boolean bool = Boolean.TRUE;
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(bool);
        this.f7436q = MutableStateFlow;
        this.f7437r = MutableStateFlow;
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(bool);
        this.f7438s = MutableStateFlow2;
        this.f7439t = MutableStateFlow2;
        this.f7440u = new ArrayList();
        this.f7441v = new HashSet();
        this.w = new MutableLiveData(new ArrayList());
        this.f7442x = new MutableLiveData(new ArrayList());
        this.f7443y = new MutableLiveData("");
        MutableLiveData mutableLiveData = new MutableLiveData(Float.valueOf(1.0f));
        this.f7444z = mutableLiveData;
        this.A = mutableLiveData;
        Float fValueOf = Float.valueOf(0.0f);
        MutableLiveData mutableLiveData2 = new MutableLiveData(fValueOf);
        this.B = mutableLiveData2;
        this.C = mutableLiveData2;
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(fValueOf);
        this.D = MutableStateFlow3;
        this.E = MutableStateFlow3;
        this.H = -1;
        this.I = true;
        this.J = zIsTabletModel ? new n(this) : c0.B;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new i(this, null), 3, null);
    }

    public static boolean a(CharSequence charSequence, String str) {
        String upperCase = charSequence.toString().toUpperCase(Locale.ROOT);
        k.l(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
        return dn.n.h0(upperCase, str, false);
    }

    public final void b(HomeScreen homeScreen) {
        k.m(homeScreen, "honeyState");
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, homeScreen, 0.0f, true, false, false, true, false, 0L, 0.0f, 474, null);
    }

    public final void c() {
        HoneyState honeyState = this.f7433n;
        if (k.d(honeyState, AppScreen.AddWidget.INSTANCE)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            return;
        }
        if (k.d(honeyState, AppScreen.AddWidgetFolder.INSTANCE)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, AppScreen.OpenFolder.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            return;
        }
        if (k.d(honeyState, AppScreen.AddWidgetPopupFolder.INSTANCE)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, AppScreen.OpenPopupFolder.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            return;
        }
        if (k.d(honeyState, HomeScreen.AddWidget.INSTANCE)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            return;
        }
        if (k.d(honeyState, HomeScreen.AddWidgetFolder.INSTANCE)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, HomeScreen.OpenFolder.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        } else if (k.d(honeyState, HomeScreen.AddWidgetPopupFolder.INSTANCE)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, HomeScreen.OpenPopupFolder.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        } else if (k.d(honeyState, HomeScreen.WidgetList.INSTANCE)) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f7428i, HomeScreen.Edit.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        }
    }

    public final boolean d() {
        return this.f7429j.isDefaultTheme();
    }

    public final boolean e() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f7430k, "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void f() {
        LogTagBuildersKt.info(this, "load widget: load all Widgets, isMainState : " + DeviceStatusSource.DefaultImpls.isMainState$default(this.f7431l, false, 1, null));
        ArrayList arrayList = (ArrayList) this.w.getValue();
        if (arrayList != null) {
            arrayList.clear();
        }
        this.f7440u.clear();
        if (!Rune.Companion.getSUPPORT_EASY_MODE_WIDGET()) {
            this.f7441v.add(new ComponentName(WidgetSearchProvider.LAUNCHER_PACKAGE, "com.android.homescreen.easyWidget.EasyModeWidgetProvider"));
        }
        WidgetListOption widgetListOption = this.f7434o;
        boolean z2 = widgetListOption != null && widgetListOption.getLoadSuggestion();
        e eVar = this.f7427h;
        if (z2) {
            f fVar = (f) eVar;
            fVar.getClass();
            FlowKt.launchIn(FlowKt.onEach(FlowKt.flowOn(FlowKt.flow(new b(fVar, null)), fVar.f8861k), new j(this, null)), ViewModelKt.getViewModelScope(this));
        }
        WidgetListOption widgetListOption2 = this.f7434o;
        String filterPackage = widgetListOption2 != null ? widgetListOption2.getFilterPackage() : null;
        WidgetListOption widgetListOption3 = this.f7434o;
        int[] filterSpan = widgetListOption3 != null ? widgetListOption3.getFilterSpan() : null;
        boolean z3 = (k.d(this.f7433n, HomeScreen.EditStackWidgetList.INSTANCE) || k.d(this.f7433n, HomeScreen.CreateStackWidgetList.INSTANCE)) ? false : true;
        WidgetListOption widgetListOption4 = this.f7434o;
        UserHandle userId = widgetListOption4 != null ? widgetListOption4.getUserId() : null;
        f fVar2 = (f) eVar;
        fVar2.getClass();
        FlowKt.launchIn(FlowKt.onEach(FlowKt.flowOn(FlowKt.flow(new a(fVar2, filterPackage, z3, filterSpan, userId, null)), fVar2.f8861k), new hf.k(this, null)), ViewModelKt.getViewModelScope(this));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void g(WidgetListSpaceViewModel widgetListSpaceViewModel) {
        k.m(widgetListSpaceViewModel, "listViewModel");
        this.f7434o = widgetListSpaceViewModel.f7424n;
        MutableLiveData mutableLiveData = this.w;
        ArrayList arrayList = (ArrayList) mutableLiveData.getValue();
        if (arrayList != null) {
            arrayList.clear();
        }
        ArrayList arrayList2 = (ArrayList) mutableLiveData.getValue();
        if (arrayList2 != null) {
            arrayList2.addAll(widgetListSpaceViewModel.f7419i);
        }
        ArrayList arrayList3 = this.f7440u;
        arrayList3.clear();
        arrayList3.addAll(widgetListSpaceViewModel.f7423m);
        if (!k.d(widgetListSpaceViewModel.f7421k, "")) {
            this.f7443y.setValue(widgetListSpaceViewModel.f7421k);
        }
        this.H = widgetListSpaceViewModel.f7425o;
        this.f7436q.setValue(Boolean.valueOf(widgetListSpaceViewModel.f7422l));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7432m;
    }

    public final void h(WidgetListData widgetListData) {
        k.m(widgetListData, "selectedData");
        ArrayList arrayList = new ArrayList();
        arrayList.add(widgetListData);
        this.f7442x.postValue(arrayList);
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        LogTagBuildersKt.info(this, "onCleared");
    }
}
