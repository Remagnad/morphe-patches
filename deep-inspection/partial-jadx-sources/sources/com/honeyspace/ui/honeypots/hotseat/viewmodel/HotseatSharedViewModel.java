package com.honeyspace.ui.honeypots.hotseat.viewmodel;

import androidx.lifecycle.ViewModel;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import gi.k;
import java.util.LinkedHashSet;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class HotseatSharedViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DeviceStatusSource f6974e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f6975h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public DisplayType f6976i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinkedHashSet f6977j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinkedHashSet f6978k;

    @Inject
    public HotseatSharedViewModel(DeviceStatusSource deviceStatusSource) {
        k.m(deviceStatusSource, "deviceStatusSource");
        this.f6974e = deviceStatusSource;
        this.f6975h = "HotseatSharedViewModel";
        this.f6976i = deviceStatusSource.getCurrentDisplay();
        this.f6977j = new LinkedHashSet();
        this.f6978k = new LinkedHashSet();
    }

    public final void a(int i6) {
        LogTagBuildersKt.info(this, "updateDisplayType, displayType: " + i6);
        if (i6 == 0) {
            this.f6978k.clear();
        } else {
            this.f6977j.clear();
        }
    }

    public final DisplayType b() {
        return this.f6976i;
    }

    public final void c(int i6, String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        LogTagBuildersKt.info(this, "updateCurrentDirtyPackage, displayType: " + i6 + " packageName: " + str);
        if (i6 == 0) {
            this.f6977j.add(str);
        } else {
            this.f6978k.add(str);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6975h;
    }
}
