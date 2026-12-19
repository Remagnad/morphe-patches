package com.honeyspace.core.repository;

import android.content.Context;
import android.content.pm.PackageInstaller;
import android.util.SparseArray;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.InstallSessionSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharingStarted;

/* JADX INFO: loaded from: classes.dex */
public final class w0 implements InstallSessionSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f6165e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f6166h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f6167i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final PackageInstaller f6168j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final SparseArray f6169k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final SharedFlow f6170l;

    @Inject
    public w0(CoroutineScope coroutineScope, @ApplicationContext Context context) {
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(context, "context");
        this.f6165e = coroutineScope;
        this.f6166h = context;
        this.f6167i = "InstallSessionSourceImpl";
        this.f6168j = context.getPackageManager().getPackageInstaller();
        this.f6169k = new SparseArray();
        this.f6170l = FlowKt.shareIn(FlowKt.callbackFlow(new v0(this, null)), coroutineScope, SharingStarted.Companion.getEagerly(), 0);
    }

    public final PackageInstaller.SessionInfo c(int i6) {
        PackageInstaller.SessionInfo sessionInfo = this.f6168j.getSessionInfo(i6);
        if (sessionInfo != null && sessionInfo.installerPackageName != null) {
            String str = sessionInfo.appPackageName;
            if (!(str == null || str.length() == 0) && sessionInfo.getAppIcon() != null) {
                CharSequence charSequence = sessionInfo.appLabel;
                if (!(charSequence == null || charSequence.length() == 0)) {
                    return sessionInfo;
                }
            }
        }
        return null;
    }

    @Override // com.honeyspace.sdk.source.InstallSessionSource
    public final Flow getPackageInstallerSessionEvent() {
        return this.f6170l;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6167i;
    }
}
