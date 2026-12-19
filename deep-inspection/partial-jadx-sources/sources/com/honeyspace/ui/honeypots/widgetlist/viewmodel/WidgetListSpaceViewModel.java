package com.honeyspace.ui.honeypots.widgetlist.viewmodel;

import androidx.lifecycle.ViewModel;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.data.WidgetListOption;
import java.util.ArrayList;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetListSpaceViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f7418h;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WidgetListOption f7424n;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7417e = "WidgetListSpaceViewModel";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f7419i = new ArrayList();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public HoneyState f7420j = HomeScreen.WidgetList.INSTANCE;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f7421k = "";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f7422l = true;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ArrayList f7423m = new ArrayList();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f7425o = -1;

    @Inject
    public WidgetListSpaceViewModel() {
    }

    public final void a() {
        LogTagBuildersKt.info(this, "data cleared");
        this.f7418h = false;
        this.f7419i.clear();
        this.f7421k = "";
        this.f7422l = true;
        this.f7423m.clear();
        this.f7424n = null;
        this.f7425o = -1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7417e;
    }
}
