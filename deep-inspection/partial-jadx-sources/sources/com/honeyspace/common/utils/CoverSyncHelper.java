package com.honeyspace.common.utils;

import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import gi.k;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
@HoneySpaceScoped
public final class CoverSyncHelper {
    public static final Companion Companion = new Companion(null);
    private static final int DEFAULT_COUNT = 0;
    private final CommonSettingsDataSource commonSettingsDataSource;
    private final DeviceStatusSource deviceStatusSource;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public CoverSyncHelper(CommonSettingsDataSource commonSettingsDataSource, DeviceStatusSource deviceStatusSource) {
        k.m(commonSettingsDataSource, "commonSettingsDataSource");
        k.m(deviceStatusSource, "deviceStatusSource");
        this.commonSettingsDataSource = commonSettingsDataSource;
        this.deviceStatusSource = deviceStatusSource;
    }

    public static /* synthetic */ int getCoverSyncPlusPageRank$default(CoverSyncHelper coverSyncHelper, int i6, int i10, boolean z2, int i11, Object obj) {
        if ((i11 & 4) != 0) {
            z2 = false;
        }
        return coverSyncHelper.getCoverSyncPlusPageRank(i6, i10, z2);
    }

    public static /* synthetic */ DisplayType getCurrentDisplay$default(CoverSyncHelper coverSyncHelper, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        return coverSyncHelper.getCurrentDisplay(z2);
    }

    private final SharedPreferences getPrefs(Context context) {
        return context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
    }

    public static /* synthetic */ boolean isCoverSyncedDisplay$default(CoverSyncHelper coverSyncHelper, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        return coverSyncHelper.isCoverSyncedDisplay(z2);
    }

    public static /* synthetic */ boolean useCoverData$default(CoverSyncHelper coverSyncHelper, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        return coverSyncHelper.useCoverData(z2);
    }

    public final int getCoverSyncPlusPageRank(int i6, int i10, boolean z2) {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || !isCoverMainSyncEnabled() || !this.deviceStatusSource.isMainState(z2)) {
            return -1;
        }
        if (i6 - 1 > i10) {
            return i10 + 1;
        }
        if (i10 > 0) {
            return i10 - 1;
        }
        return -1;
    }

    public final DisplayType getCurrentDisplay(boolean z2) {
        return useCoverData(z2) ? DeviceStatusSource.Companion.getDISPLAY_COVER() : this.deviceStatusSource.getCurrentDisplayType(z2);
    }

    public final int getSyncOnGuideCount(Context context, String str) {
        k.m(context, "context");
        k.m(str, "key");
        return getPrefs(context).getInt(str, 0);
    }

    public final boolean isCoverMainSyncEnabled() {
        StateFlow<Boolean> coverMainSync = this.commonSettingsDataSource.getCoverMainSync();
        return coverMainSync != null && coverMainSync.getValue().booleanValue();
    }

    public final boolean isCoverSyncedDisplay() {
        return isCoverMainSyncEnabled() && DeviceStatusSource.DefaultImpls.isMainState$default(this.deviceStatusSource, false, 1, null);
    }

    public final void setSyncOnGuideCount(Context context, String str, int i6) {
        k.m(context, "context");
        k.m(str, "key");
        getPrefs(context).edit().putInt(str, i6).apply();
    }

    public final boolean useCoverData(boolean z2) {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return false;
        }
        StateFlow<Boolean> coverMainSync = this.commonSettingsDataSource.getCoverMainSync();
        return (coverMainSync != null && coverMainSync.getValue().booleanValue()) || this.deviceStatusSource.isCoverState(z2);
    }

    public final boolean isCoverSyncedDisplay(boolean z2) {
        return isCoverMainSyncEnabled() && this.deviceStatusSource.isMainState(z2);
    }
}
