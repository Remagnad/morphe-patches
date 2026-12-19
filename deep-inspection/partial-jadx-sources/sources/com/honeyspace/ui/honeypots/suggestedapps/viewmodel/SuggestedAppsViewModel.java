package com.honeyspace.ui.honeypots.suggestedapps.viewmodel;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.suggestedapps.LayoutStyle;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import hc.c;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.j;
import pd.a;
import rd.e;
import sf.b;
import sf.f;
import sf.g;

/* JADX INFO: loaded from: classes2.dex */
public final class SuggestedAppsViewModel extends ViewModel implements LogTag {
    public boolean A;
    public Job B;
    public LayoutStyle C;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7154e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f7155h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemController f7156i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyScreenManager f7157j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySharedData f7158k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f f7159l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f7160m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f7161n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f7162o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f7163p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableLiveData f7164q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableLiveData f7165r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableLiveData f7166s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableLiveData f7167t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f7168u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f7169v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f7170x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f7171y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f7172z;

    @Inject
    public SuggestedAppsViewModel(@ApplicationContext Context context, a aVar, HoneySystemController honeySystemController, HoneyScreenManager honeyScreenManager, HoneySharedData honeySharedData, f fVar, b bVar, g gVar) {
        Flow flowOnEach;
        k.m(context, "context");
        k.m(aVar, "suggestedAppsRepository");
        k.m(honeySystemController, "honeySystemController");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(honeySharedData, "honeySharedData");
        k.m(fVar, "suggestedAppsTop");
        k.m(bVar, "subViewsFullscreenProgress");
        k.m(gVar, "taskSwiping");
        this.f7154e = context;
        this.f7155h = aVar;
        this.f7156i = honeySystemController;
        this.f7157j = honeyScreenManager;
        this.f7158k = honeySharedData;
        this.f7159l = fVar;
        this.f7160m = "SuggestedAppsViewModel";
        this.f7161n = k.G(new c(13, this));
        ArrayList arrayList = new ArrayList();
        this.f7162o = arrayList;
        this.f7163p = arrayList;
        Boolean bool = Boolean.FALSE;
        MutableLiveData mutableLiveData = new MutableLiveData(bool);
        this.f7164q = mutableLiveData;
        this.f7165r = mutableLiveData;
        MutableLiveData mutableLiveData2 = new MutableLiveData(bool);
        this.f7166s = mutableLiveData2;
        this.f7167t = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(Float.valueOf(1.0f));
        this.f7168u = mutableLiveData3;
        this.f7169v = mutableLiveData3;
        MutableLiveData mutableLiveData4 = new MutableLiveData(0);
        this.w = mutableLiveData4;
        this.f7170x = mutableLiveData4;
        this.A = true;
        this.C = new LayoutStyle(context, false, false);
        FlowKt.launchIn(FlowKt.onEach(bVar, new rd.a(this, null)), ViewModelKt.getViewModelScope(this));
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "PredictionSuggestedAppsLaunch");
        if (event != null && (flowOnEach = FlowKt.onEach(event, new rd.b(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(this));
        }
        FlowKt.launchIn(FlowKt.onEach(gVar, new rd.c(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public final void a() {
        Object value = this.f7161n.getValue();
        k.l(value, "<get-sharedPrefs>(...)");
        if (((SharedPreferences) value).getBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, true)) {
            LogTagBuildersKt.info(this, "loadItems()");
            this.B = BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new e(this, null), 3, null);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7160m;
    }
}
