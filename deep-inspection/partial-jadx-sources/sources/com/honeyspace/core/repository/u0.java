package com.honeyspace.core.repository;

import android.content.pm.PackageInstaller;
import android.os.UserHandle;
import android.util.SparseArray;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageInstallerSessionEvent;
import com.honeyspace.sdk.source.entity.PackageKey;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class u0 extends PackageInstaller.SessionCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ w0 f6153a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f6154b;

    public u0(w0 w0Var, ProducerScope producerScope) {
        this.f6153a = w0Var;
        this.f6154b = producerScope;
    }

    @Override // android.content.pm.PackageInstaller.SessionCallback
    public final void onActiveChanged(int i6, boolean z2) {
        this.f6154b.mo204trySendJP2dKIU(new PackageInstallerSessionEvent.ActiveChanged(i6, z2));
    }

    @Override // android.content.pm.PackageInstaller.SessionCallback
    public final void onBadgingChanged(int i6) {
        LogTagBuildersKt.info(this.f6153a, "onBadgingChanged " + i6);
        PackageKey packageKey = (PackageKey) this.f6153a.f6169k.get(i6);
        if (packageKey != null) {
            LogTagBuildersKt.info(this.f6153a, "already handled " + packageKey);
            return;
        }
        PackageInstaller.SessionInfo sessionInfoC = this.f6153a.c(i6);
        if (sessionInfoC != null) {
            w0 w0Var = this.f6153a;
            ProducerScope producerScope = this.f6154b;
            SparseArray sparseArray = w0Var.f6169k;
            String str = sessionInfoC.appPackageName;
            gi.k.j(str);
            UserHandle user = sessionInfoC.getUser();
            gi.k.l(user, "it.user");
            sparseArray.set(i6, new PackageKey(str, user));
            ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(new PackageInstallerSessionEvent.BadgingChanged(sessionInfoC)));
        }
    }

    @Override // android.content.pm.PackageInstaller.SessionCallback
    public final void onCreated(int i6) {
        LogTagBuildersKt.info(this.f6153a, "onCreated " + i6);
        PackageInstaller.SessionInfo sessionInfoC = this.f6153a.c(i6);
        if (sessionInfoC != null) {
            w0 w0Var = this.f6153a;
            ProducerScope producerScope = this.f6154b;
            SparseArray sparseArray = w0Var.f6169k;
            String str = sessionInfoC.appPackageName;
            gi.k.j(str);
            UserHandle user = sessionInfoC.getUser();
            gi.k.l(user, "it.user");
            sparseArray.set(i6, new PackageKey(str, user));
            ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(new PackageInstallerSessionEvent.Created(sessionInfoC)));
        }
    }

    @Override // android.content.pm.PackageInstaller.SessionCallback
    public final void onFinished(int i6, boolean z2) {
        w0 w0Var = this.f6153a;
        LogTagBuildersKt.info(w0Var, "onFinished " + i6 + ", " + z2);
        PackageKey packageKey = (PackageKey) w0Var.f6169k.get(i6);
        if (packageKey != null) {
            w0Var.f6169k.remove(i6);
            ChannelResult.m209boximpl(this.f6154b.mo204trySendJP2dKIU(new PackageInstallerSessionEvent.Finished(packageKey, z2)));
        }
    }

    @Override // android.content.pm.PackageInstaller.SessionCallback
    public final void onProgressChanged(int i6, float f10) {
        this.f6154b.mo204trySendJP2dKIU(new PackageInstallerSessionEvent.ProgressChanged(i6, f10));
    }
}
