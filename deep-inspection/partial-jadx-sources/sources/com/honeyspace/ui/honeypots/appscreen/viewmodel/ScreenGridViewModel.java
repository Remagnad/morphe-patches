package com.honeyspace.ui.honeypots.appscreen.viewmodel;

import android.content.Context;
import android.graphics.Point;
import android.support.v4.media.e;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.util.PackageUtils;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Locale;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.StateFlow;
import ta.l;
import ta.n;
import ta.p;

/* JADX INFO: loaded from: classes2.dex */
public final class ScreenGridViewModel extends ViewModel {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6743e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f6744h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyScreenManager f6745i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final DeviceStatusSource f6746j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoverSyncHelper f6747k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final PreferenceDataSource f6748l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final SALogging f6749m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableLiveData f6750n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableLiveData f6751o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableLiveData f6752p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableLiveData f6753q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public l f6754r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Locale f6755s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f6756t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f6757u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f6758v;

    @Inject
    public ScreenGridViewModel(@ApplicationContext Context context, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, DeviceStatusSource deviceStatusSource, CoverSyncHelper coverSyncHelper, PreferenceDataSource preferenceDataSource, SALogging sALogging) {
        k.m(context, "applicationContext");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(sALogging, "saLogging");
        this.f6743e = context;
        this.f6744h = honeySharedData;
        this.f6745i = honeyScreenManager;
        this.f6746j = deviceStatusSource;
        this.f6747k = coverSyncHelper;
        this.f6748l = preferenceDataSource;
        this.f6749m = sALogging;
        MutableLiveData mutableLiveData = new MutableLiveData("");
        this.f6750n = mutableLiveData;
        this.f6751o = mutableLiveData;
        MutableLiveData mutableLiveData2 = new MutableLiveData(Boolean.FALSE);
        this.f6752p = mutableLiveData2;
        this.f6753q = mutableLiveData2;
        this.f6755s = context.getResources().getConfiguration().getLocales().get(0);
        this.f6756t = 4;
        this.f6757u = 5;
        this.f6758v = e.q(", ", context.getString(R.string.selected));
    }

    public final void a(Context context) {
        k.m(context, "context");
        PackageUtils.INSTANCE.startHomeSettingActivity(context, this.f6745i.getSettingsValue());
        b();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new p(this, null), 3, null);
        SALogging.insertEventLog$default(this.f6749m, context, SALogging.Constants.Screen.SETTINGS_APPS_GRID, SALogging.Constants.Event.APPS_GRID_CANCEL, 0L, null, null, 56, null);
    }

    public final void b() {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new n(this, null), 3, null);
    }

    public final Point c() {
        boolean support_foldable_cover_home = Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME();
        PreferenceDataSource preferenceDataSource = this.f6748l;
        if (!support_foldable_cover_home || (!DeviceStatusSource.DefaultImpls.isCoverState$default(this.f6746j, false, 1, null) && !this.f6747k.isCoverSyncedDisplay())) {
            return new Point(preferenceDataSource.getApplistCellX().getValue().intValue(), preferenceDataSource.getApplistCellY().getValue().intValue());
        }
        StateFlow<Integer> applistCellXForCover = preferenceDataSource.getApplistCellXForCover();
        int iIntValue = applistCellXForCover != null ? applistCellXForCover.getValue().intValue() : 4;
        StateFlow<Integer> applistCellYForCover = preferenceDataSource.getApplistCellYForCover();
        return new Point(iIntValue, applistCellYForCover != null ? applistCellYForCover.getValue().intValue() : 5);
    }

    public final String d() {
        return this.f6756t + "x" + this.f6757u;
    }

    public final boolean e() {
        SupportedGridStyle supportedGridStyle;
        l lVar = this.f6754r;
        if (lVar == null || (supportedGridStyle = lVar.f22984b) == null) {
            return false;
        }
        return supportedGridStyle.isNeedArabicDigits(this.f6755s);
    }
}
