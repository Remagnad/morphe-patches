package com.honeyspace.core.repository;

import android.content.pm.LauncherApps;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import java.util.List;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class f1 extends LauncherApps.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h1 f5931a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f5932b;

    public f1(h1 h1Var, ProducerScope producerScope) {
        this.f5931a = h1Var;
        this.f5932b = producerScope;
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackageAdded(String str, UserHandle userHandle) {
        if (str == null || userHandle == null) {
            return;
        }
        LogTagBuildersKt.info(this.f5931a, "onPackageAdded - " + str + " " + userHandle);
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.Added(str, userHandle, nm.o.f18313e));
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackageChanged(String str, UserHandle userHandle) {
        if (str == null || userHandle == null) {
            return;
        }
        LogTagBuildersKt.info(this.f5931a, "onPackageChanged - " + str + " " + userHandle);
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.Changed(str, userHandle, nm.o.f18313e));
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackageRemoved(String str, UserHandle userHandle) {
        if (str == null || userHandle == null) {
            return;
        }
        LogTagBuildersKt.info(this.f5931a, "onPackageRemoved - " + str + " " + userHandle);
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.Removed(str, userHandle));
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesAvailable(String[] strArr, UserHandle userHandle, boolean z2) {
        boolean z3 = true;
        if (strArr != null) {
            if (!(strArr.length == 0)) {
                z3 = false;
            }
        }
        if (z3 || userHandle == null) {
            return;
        }
        LogTagBuildersKt.info(this.f5931a, "onPackagesAvailable - " + strArr[0] + " " + userHandle);
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.Available(strArr, userHandle, z2, null, null, 24, null));
    }

    /* JADX WARN: Code duplicated, block: B:11:0x000f  */
    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesSuspended(String[] strArr, UserHandle userHandle) {
        boolean z2;
        if (strArr == null) {
            z2 = true;
        } else {
            if (strArr.length == 0) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2 || userHandle == null) {
            return;
        }
        LogTagBuildersKt.info(this.f5931a, "onPackagesSuspended - " + strArr[0] + " " + userHandle);
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.Suspended(strArr, userHandle, true));
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesUnavailable(String[] strArr, UserHandle userHandle, boolean z2) {
        boolean z3 = true;
        if (strArr != null) {
            if (!(strArr.length == 0)) {
                z3 = false;
            }
        }
        if (z3 || userHandle == null) {
            return;
        }
        LogTagBuildersKt.info(this.f5931a, "onPackagesUnavailable - " + strArr[0] + " " + userHandle);
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.Unavailable(strArr, userHandle, z2, null, 8, null));
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onPackagesUnsuspended(String[] strArr, UserHandle userHandle) {
        boolean z2 = true;
        if (strArr != null) {
            if (!(strArr.length == 0)) {
                z2 = false;
            }
        }
        if (z2 || userHandle == null) {
            return;
        }
        LogTagBuildersKt.info(this.f5931a, "onPackagesUnSuspended - " + strArr[0] + " " + userHandle);
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.Suspended(strArr, userHandle, false));
    }

    @Override // android.content.pm.LauncherApps.Callback
    public final void onShortcutsChanged(String str, List list, UserHandle userHandle) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(list, "shortcuts");
        gi.k.m(userHandle, "user");
        StringBuilder sbU = android.support.v4.media.e.u("onShortcutsChanged ", str, " - ", list.size(), " ");
        sbU.append(userHandle);
        LogTagBuildersKt.info(this.f5931a, sbU.toString());
        this.f5932b.mo204trySendJP2dKIU(new PackageOperation.ShortcutChanged(str, list, userHandle));
    }
}
