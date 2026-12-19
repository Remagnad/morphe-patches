package com.honeyspace.ui.honeypots.homescreen.viewmodel;

import ac.a;
import android.content.Context;
import android.graphics.Point;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dn.n;
import gi.k;
import java.util.Locale;
import javax.inject.Inject;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import yb.g;

/* JADX INFO: loaded from: classes2.dex */
public final class HomeGridViewModel extends ViewModel implements LogTag {

    @Inject
    public AccessibilityUtils accessibilityUtils;

    @Inject
    public CoverSyncHelper coverSyncHelper;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6922e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f6923h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PreferenceDataSource f6924i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyScreenManager f6925j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final SupportedGridStyle f6926k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final SALogging f6927l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f6928m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableStateFlow f6929n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableStateFlow f6930o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableLiveData f6931p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableLiveData f6932q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public g f6933r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableStateFlow f6934s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final StateFlow f6935t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Locale f6936u;

    @Inject
    public HomeGridViewModel(@ApplicationContext Context context, HoneySharedData honeySharedData, PreferenceDataSource preferenceDataSource, HoneyScreenManager honeyScreenManager, SupportedGridStyle supportedGridStyle, SALogging sALogging) {
        k.m(context, "context");
        k.m(honeySharedData, "honeySharedData");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(supportedGridStyle, "supportedGridStyle");
        k.m(sALogging, "saLogging");
        this.f6922e = context;
        this.f6923h = honeySharedData;
        this.f6924i = preferenceDataSource;
        this.f6925j = honeyScreenManager;
        this.f6926k = supportedGridStyle;
        this.f6927l = sALogging;
        this.f6928m = "HomeGridViewModel";
        Point pointA = a();
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(b(pointA.x, pointA.y));
        this.f6929n = MutableStateFlow;
        this.f6930o = MutableStateFlow;
        MutableLiveData mutableLiveData = new MutableLiveData(Boolean.FALSE);
        this.f6931p = mutableLiveData;
        this.f6932q = mutableLiveData;
        g gVar = this.f6933r;
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(gVar != null ? gVar.f26031c : null);
        this.f6934s = MutableStateFlow2;
        this.f6935t = FlowKt.asStateFlow(MutableStateFlow2);
        this.f6936u = context.getResources().getConfiguration().getLocales().get(0);
        FlowKt.launchIn(FlowKt.onEach(MutableStateFlow, new a(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public final Point a() {
        boolean zIsCoverGridState = this.f6926k.isCoverGridState();
        PreferenceDataSource preferenceDataSource = this.f6924i;
        if (!zIsCoverGridState) {
            return new Point(preferenceDataSource.getWorkspaceCellX().getValue().intValue(), preferenceDataSource.getWorkspaceCellY().getValue().intValue());
        }
        StateFlow<Integer> workspaceCellXForCover = preferenceDataSource.getWorkspaceCellXForCover();
        int iIntValue = workspaceCellXForCover != null ? workspaceCellXForCover.getValue().intValue() : preferenceDataSource.getWorkspaceCellX().getValue().intValue();
        StateFlow<Integer> workspaceCellYForCover = preferenceDataSource.getWorkspaceCellYForCover();
        return new Point(iIntValue, workspaceCellYForCover != null ? workspaceCellYForCover.getValue().intValue() : preferenceDataSource.getWorkspaceCellY().getValue().intValue());
    }

    public final String b(int i6, int i10) {
        if (d()) {
            SupportedGridStyle supportedGridStyle = this.f6926k;
            Locale locale = this.f6936u;
            return com.honeyspace.ui.common.parser.a.k(supportedGridStyle.toLocaleDigits(i10, locale), "x", supportedGridStyle.toLocaleDigits(i6, locale));
        }
        return i6 + "x" + i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void c() {
        MutableLiveData mutableLiveData = this.f6931p;
        SupportedGridStyle supportedGridStyle = this.f6926k;
        boolean zIsCoverGridState = supportedGridStyle.isCoverGridState();
        PreferenceDataSource preferenceDataSource = this.f6924i;
        StateFlow<Integer> workspaceCellXForCover = zIsCoverGridState ? preferenceDataSource.getWorkspaceCellXForCover() : preferenceDataSource.getWorkspaceCellX();
        StateFlow<Integer> workspaceCellYForCover = supportedGridStyle.isCoverGridState() ? preferenceDataSource.getWorkspaceCellYForCover() : preferenceDataSource.getWorkspaceCellY();
        MutableStateFlow mutableStateFlow = this.f6930o;
        boolean z2 = true;
        if ((workspaceCellXForCover != null && workspaceCellXForCover.getValue().intValue() == Integer.parseInt((String) n.D0((CharSequence) mutableStateFlow.getValue(), new String[]{"x"}).get(d() ? 1 : 0))) != false) {
            if ((workspaceCellYForCover != null && workspaceCellYForCover.getValue().intValue() == Integer.parseInt((String) n.D0((CharSequence) mutableStateFlow.getValue(), new String[]{"x"}).get(!d() ? 1 : 0))) != false) {
                z2 = false;
            }
        }
        mutableLiveData.setValue(Boolean.valueOf(z2));
    }

    public final boolean d() {
        return this.f6926k.isNeedArabicDigits(this.f6936u);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6928m;
    }
}
