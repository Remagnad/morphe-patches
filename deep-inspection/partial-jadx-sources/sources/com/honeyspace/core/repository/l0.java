package com.honeyspace.core.repository;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.PackageOperation;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f6003e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f6004h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f6004h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l0 l0Var = new l0(this.f6004h, continuation);
        l0Var.f6003e = obj;
        return l0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l0 l0Var = (l0) create((PackageOperation) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        PackageOperation packageOperation = (PackageOperation) this.f6003e;
        if (packageOperation instanceof PackageOperation.Removed) {
            PackageOperation.Removed removed = (PackageOperation.Removed) packageOperation;
            LogTagBuildersKt.info(this.f6004h, "Package removed : " + removed.getPackageName());
            r0 r0Var = this.f6004h;
            String packageName = removed.getPackageName();
            UserHandle user = removed.getUser();
            r0Var.d(packageName, user);
            synchronized (r0Var.f6096p) {
                r0Var.f6096p.removeIf(new u4.o0(4, new o0(packageName, user, 1)));
            }
            r0 r0Var2 = this.f6004h;
            String packageName2 = removed.getPackageName();
            removed.getUser();
            r0.c(r0Var2, packageName2);
        } else if (packageOperation instanceof PackageOperation.Added) {
            PackageOperation.Added added = (PackageOperation.Added) packageOperation;
            LogTagBuildersKt.info(this.f6004h, "Package added : " + added.getPackageName());
            List<LauncherActivityInfo> infoList = added.getInfoList();
            r0 r0Var3 = this.f6004h;
            for (LauncherActivityInfo launcherActivityInfo : infoList) {
                ComponentName componentName = launcherActivityInfo.getComponentName();
                gi.k.l(componentName, "info.componentName");
                UserHandle user2 = launcherActivityInfo.getUser();
                gi.k.l(user2, "info.user");
                r0.a(r0Var3, new ComponentKey(componentName, user2));
            }
            r0 r0Var4 = this.f6004h;
            String packageName3 = added.getPackageName();
            r0Var4.getClass();
            if (gi.k.d(packageName3, "com.samsung.android.game.gamehome")) {
                r0Var4.f6092l.initGameObserver();
            }
        } else if (packageOperation instanceof PackageOperation.Changed) {
            PackageOperation.Changed changed = (PackageOperation.Changed) packageOperation;
            LogTagBuildersKt.info(this.f6004h, "Package changed : " + changed.getPackageName());
            if (!r0.b(this.f6004h, changed.getPackageName(), changed.getUser())) {
                this.f6004h.d(changed.getPackageName(), changed.getUser());
                List hiddenItems = this.f6004h.getHiddenItems();
                List<LauncherActivityInfo> infoList2 = changed.getInfoList();
                r0 r0Var5 = this.f6004h;
                for (LauncherActivityInfo launcherActivityInfo2 : infoList2) {
                    ComponentName componentName2 = launcherActivityInfo2.getComponentName();
                    gi.k.l(componentName2, "it.componentName");
                    UserHandle user3 = launcherActivityInfo2.getUser();
                    gi.k.l(user3, "it.user");
                    ComponentKey componentKey = new ComponentKey(componentName2, user3);
                    if (!hiddenItems.contains(componentKey)) {
                        r0.a(r0Var5, componentKey);
                    }
                }
                r0 r0Var6 = this.f6004h;
                String packageName4 = changed.getPackageName();
                changed.getUser();
                r0.c(r0Var6, packageName4);
            }
        } else if (packageOperation instanceof PackageOperation.Available) {
            PackageOperation.Available available = (PackageOperation.Available) packageOperation;
            LogTagBuildersKt.info(this.f6004h, "Package available " + available.getPackageNames());
            List<LauncherActivityInfo> infoList3 = available.getInfoList();
            r0 r0Var7 = this.f6004h;
            for (LauncherActivityInfo launcherActivityInfo3 : infoList3) {
                ComponentName componentName3 = launcherActivityInfo3.getComponentName();
                gi.k.l(componentName3, "info.componentName");
                UserHandle user4 = launcherActivityInfo3.getUser();
                gi.k.l(user4, "info.user");
                r0.a(r0Var7, new ComponentKey(componentName3, user4));
            }
        } else if (packageOperation instanceof PackageOperation.Unavailable) {
            r0 r0Var8 = this.f6004h;
            PackageOperation.Unavailable unavailable = (PackageOperation.Unavailable) packageOperation;
            String reason = unavailable.getReason();
            String[] packageNames = unavailable.getPackageNames();
            LogTagBuildersKt.info(r0Var8, "Package unavailable : " + reason + " " + (packageNames != null ? Boxing.boxInt(packageNames.length) : null));
            UserHandle user5 = packageOperation.getUser();
            if (user5 != null) {
                r0 r0Var9 = this.f6004h;
                String[] packageNames2 = ((PackageOperation.Unavailable) packageOperation).getPackageNames();
                if (packageNames2 != null) {
                    for (String str : packageNames2) {
                        r0Var9.d(str, user5);
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}
