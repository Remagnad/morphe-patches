package com.honeyspace.ui.honeypots.workspace.viewmodel;

import android.animation.ValueAnimator;
import android.content.Context;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AnimatorExtentionsKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.SPayHandler;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import mf.b;
import pf.c;
import pf.d;
import pf.e;
import pf.f;
import pf.h;
import pf.k;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceFastRecyclerViewModel extends FastRecyclerViewModel {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7538e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f7539h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PreferenceDataSource f7540i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoverSyncHelper f7541j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f7542k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f7543l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f7544m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableLiveData f7545n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableLiveData f7546o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableLiveData f7547p;

    @Inject
    public SPayHandler payHandler;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableLiveData f7548q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableLiveData f7549r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableLiveData f7550s;

    @Inject
    public k saLoggingHelper;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final StateFlow f7551t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final StateFlow f7552u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f7553v;
    public boolean w;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public WorkspaceFastRecyclerViewModel(@ApplicationContext Context context, b bVar, PreferenceDataSource preferenceDataSource, CoverSyncHelper coverSyncHelper, DeviceStatusSource deviceStatusSource, HoneyScreenManager honeyScreenManager) {
        super(preferenceDataSource, deviceStatusSource, coverSyncHelper, honeyScreenManager, null);
        gi.k.m(context, "context");
        gi.k.m(bVar, "workspaceRepository");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        this.f7538e = context;
        this.f7539h = bVar;
        this.f7540i = preferenceDataSource;
        this.f7541j = coverSyncHelper;
        this.f7542k = "WorkspaceFastRecyclerViewModel";
        this.f7543l = -1;
        this.f7544m = coverSyncHelper.isCoverSyncedDisplay(isPreview().getValue().booleanValue()) ? 0 : 8;
        MutableLiveData mutableLiveData = new MutableLiveData(Float.valueOf(1.0f));
        this.f7545n = mutableLiveData;
        this.f7546o = mutableLiveData;
        MutableLiveData mutableLiveData2 = new MutableLiveData(Float.valueOf(1.0f));
        this.f7547p = mutableLiveData2;
        this.f7548q = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData("");
        this.f7549r = mutableLiveData3;
        this.f7550s = mutableLiveData3;
        Flow flowFlowCombine = FlowKt.flowCombine(getCurrentPage(), getShowMinusOnePage(), new e(null));
        CoroutineScope viewModelScope = ViewModelKt.getViewModelScope(this);
        SharingStarted.Companion companion = SharingStarted.Companion;
        StateFlow stateFlowStateIn = FlowKt.stateIn(flowFlowCombine, viewModelScope, SharingStarted.Companion.WhileSubscribed$default(companion, 0L, 0L, 3, null), -1);
        this.f7551t = stateFlowStateIn;
        StateFlow stateFlowStateIn2 = FlowKt.stateIn(FlowKt.flow(new h(getPageCount(), null, this)), ViewModelKt.getViewModelScope(this), SharingStarted.Companion.WhileSubscribed$default(companion, 0L, 0L, 3, null), 0);
        this.f7552u = stateFlowStateIn2;
        FlowKt.launchIn(FlowKt.onEach(getDefaultRank(), new pf.b(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(stateFlowStateIn, new c(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(stateFlowStateIn2, new d(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public final void a() {
        c(false);
        if (this.f7541j.isCoverSyncedDisplay(isPreview().getValue().booleanValue())) {
            c(true);
        }
    }

    public final StateFlow b() {
        return this.f7551t;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void c(boolean z2) {
        int iIntValue = z2 ? this.f7553v : ((Number) this.f7551t.getValue()).intValue();
        boolean z3 = iIntValue == getDefaultRank().getValue().intValue();
        Float fValueOf = (Float) (z2 ? this.f7547p : this.f7545n).getValue();
        if (fValueOf == null) {
            fValueOf = Float.valueOf(0.0f);
        }
        float fFloatValue = fValueOf.floatValue();
        float f10 = (z3 ? 1.0f : 0.5f) * (iIntValue == -1 ? 0 : 1) * ((((Boolean) getEmptyPage().getValue().f17966e).booleanValue() && iIntValue == getPageCount().getValue().intValue() - (getShowMinusOnePage().getValue().booleanValue() ? 2 : 1)) ? 0 : 1);
        LogTagBuildersKt.info(this, "startDefaultPageAlphaAnimation, forSync? " + z2 + ", rank = " + iIntValue + ", to = " + f10);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(fFloatValue, f10);
        valueAnimatorOfFloat.setDuration(100L);
        valueAnimatorOfFloat.addUpdateListener(new r8.c(z2, this, valueAnimatorOfFloat));
        if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
            AnimatorExtentionsKt.addTraceTag(valueAnimatorOfFloat, "animateDefaultPageAlpha");
        }
        valueAnimatorOfFloat.start();
    }

    public final void d(int i6) {
        LogTagBuildersKt.info(this, "updateDefaultPageDescription");
        Context context = this.f7538e;
        String string = context.getString(R.string.default_page);
        gi.k.l(string, "context.getString(R.string.default_page)");
        int iIntValue = ((Number) this.f7551t.getValue()).intValue();
        MutableLiveData mutableLiveData = this.f7549r;
        if (iIntValue == i6) {
            String string2 = context.getString(R.string.selected);
            gi.k.l(string2, "context.getString(R.string.selected)");
            mutableLiveData.setValue(string2 + ", " + string);
            return;
        }
        String string3 = context.getString(R.string.not_selected);
        gi.k.l(string3, "context.getString(R.string.not_selected)");
        mutableLiveData.setValue(string3 + ", " + string);
    }

    public final void e(int i6) {
        if (getDefaultRank().getValue().intValue() == i6) {
            return;
        }
        if (i6 <= -1) {
            LogTagBuildersKt.warn(this, "updateDefaultRank, INVALID_VALUE!!");
            return;
        }
        LogTagBuildersKt.info(this, "updateDefaultRank: " + getDefaultRank().getValue() + " -> " + i6);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new f(this, i6, null), 3, null);
        d(i6);
        k kVar = this.saLoggingHelper;
        if (kVar != null) {
            k.e(kVar, SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_CHANGE_DEFAULT_HOME, i6, null, null, 24);
        } else {
            gi.k.Z("saLoggingHelper");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerViewModel, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7542k;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerViewModel
    public final void updateCurrentPage(int i6) {
        SPayHandler sPayHandler = this.payHandler;
        if (sPayHandler == null) {
            gi.k.Z("payHandler");
            throw null;
        }
        sPayHandler.setCurrentIndex(i6);
        if (getCurrentPage().getValue().intValue() == i6) {
            return;
        }
        SPayHandler sPayHandler2 = this.payHandler;
        if (sPayHandler2 == null) {
            gi.k.Z("payHandler");
            throw null;
        }
        sPayHandler2.updateSpayHandler();
        LogTagBuildersKt.info(this, "updateCurrentPage position : " + i6);
        super.updateCurrentPage(i6);
        d(getDefaultRank().getValue().intValue());
    }
}
