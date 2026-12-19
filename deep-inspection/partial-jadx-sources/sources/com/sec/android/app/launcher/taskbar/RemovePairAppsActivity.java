package com.sec.android.app.launcher.taskbar;

import android.os.Bundle;
import androidx.appcompat.app.a;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.dialog.RemovePairAppsDialog;
import java.util.ArrayList;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class RemovePairAppsActivity extends a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8201e = "RemovePairAppsActivity";

    @Inject
    public RemovePairAppsActivity() {
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8201e;
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Bundle extras = getIntent().getExtras();
        ArrayList<String> stringArrayList = extras != null ? extras.getStringArrayList(HoneySpaceConstants.KEY_REMOVE_PAIR_APPS_LIST) : null;
        if (stringArrayList == null) {
            stringArrayList = new ArrayList<>();
        }
        LogTagBuildersKt.info(this, "showRemovePairAppsDialog() removePairAppsList=" + stringArrayList);
        new RemovePairAppsDialog().setMessage(this, stringArrayList).setCallback(new ul.a(this, 0)).setDismissCallback(new ul.a(this, 1)).show(getFragmentManager(), "");
    }
}
