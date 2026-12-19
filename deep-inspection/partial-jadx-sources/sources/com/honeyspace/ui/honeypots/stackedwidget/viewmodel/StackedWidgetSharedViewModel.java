package com.honeyspace.ui.honeypots.stackedwidget.viewmodel;

import androidx.lifecycle.ViewModel;
import cd.f;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class StackedWidgetSharedViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7119e = "StackedWidgetSharedViewModel";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f7120h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public f f7121i;

    @Inject
    public StackedWidgetSharedViewModel() {
    }

    public final void clear() {
        LogTagBuildersKt.info(this, "clear " + this.f7120h);
        this.f7120h = -1;
        this.f7121i = null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7119e;
    }
}
