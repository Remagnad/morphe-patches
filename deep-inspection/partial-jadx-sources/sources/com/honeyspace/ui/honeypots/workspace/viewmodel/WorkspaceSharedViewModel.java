package com.honeyspace.ui.honeypots.workspace.viewmodel;

import androidx.lifecycle.ViewModel;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.entity.PendingItem;
import gi.k;
import java.util.LinkedHashSet;
import javax.inject.Inject;
import lf.i0;
import pf.l;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceSharedViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DeviceStatusSource f7554e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f7555h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f7556i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f7557j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PendingItem f7558k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public i0 f7559l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public HoneyState f7560m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public l f7561n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public DisplayType f7562o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f7563p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final LinkedHashSet f7564q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final LinkedHashSet f7565r;

    @Inject
    public WorkspaceSharedViewModel(DeviceStatusSource deviceStatusSource) {
        k.m(deviceStatusSource, "deviceStatusSource");
        this.f7554e = deviceStatusSource;
        this.f7555h = "WorkspaceSharedViewModel";
        this.f7556i = -1;
        this.f7557j = -1;
        this.f7560m = HomeScreen.Normal.INSTANCE;
        this.f7562o = deviceStatusSource.getCurrentDisplay();
        this.f7564q = new LinkedHashSet();
        this.f7565r = new LinkedHashSet();
    }

    public final void a(int i6) {
        LogTagBuildersKt.info(this, "updateDisplayType, displayType: " + i6);
        if (i6 == 0) {
            this.f7565r.clear();
        } else {
            this.f7564q.clear();
        }
    }

    public final void b(int i6, String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        LogTagBuildersKt.info(this, "updateCurrentDirtyPackage, displayType: " + i6 + " packageName: " + str);
        if (i6 == 0) {
            this.f7564q.add(str);
        } else {
            this.f7565r.add(str);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7555h;
    }

    public final String toString() {
        return "currentRank = " + this.f7556i + ", configWaitingItem = " + this.f7558k + ", configTargetItem = " + this.f7559l + ", currentHoneyState = " + this.f7560m;
    }
}
