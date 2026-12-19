package com.android.launcher3;

import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import q8.g;
import t4.c;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class ForceLauncherRefreshReceiver extends c implements LogTag {

    @Inject
    public g honeySpaceComponentManager;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f4811j;

    public ForceLauncherRefreshReceiver() {
        super(0);
        this.f4811j = "ForceLauncherRefreshReceiver";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4811j;
    }

    @Override // t4.c, android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        super.onReceive(context, intent);
        k.m(context, "context");
        k.m(intent, "intent");
        LogTagBuildersKt.info(this, "[onReceive] intent:" + intent);
        if (k.d(intent.getAction(), "com.sec.sprextension.FORCE_LAUNCHER_REFRESH")) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new t4.a(this, null), 3, null);
        }
    }
}
