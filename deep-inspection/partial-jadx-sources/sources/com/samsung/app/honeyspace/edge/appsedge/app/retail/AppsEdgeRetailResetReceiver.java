package com.samsung.app.honeyspace.edge.appsedge.app.retail;

import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import t4.c;
import wi.a;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class AppsEdgeRetailResetReceiver extends c implements LogTag {

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7730j;

    @Inject
    public a preferencesHelper;

    public AppsEdgeRetailResetReceiver() {
        super(3);
        this.f7730j = "AppsEdge.RetailReceiver";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7730j;
    }

    @Override // t4.c, android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        super.onReceive(context, intent);
        k.m(context, "context");
        k.m(intent, "intent");
        LogTagBuildersKt.info(this, "onReceive: action=" + intent.getAction());
        if (k.d(intent.getAction(), "com.samsung.sea.rm.DEMO_RESET_STARTED")) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new fi.a(this, context, null), 3, null);
        }
    }
}
