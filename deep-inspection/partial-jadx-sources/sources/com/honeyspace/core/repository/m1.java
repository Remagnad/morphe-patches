package com.honeyspace.core.repository;

import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q1 f6017e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f6017e = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m1(this.f6017e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m1 m1Var = (m1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        m1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        q1 q1Var = this.f6017e;
        List<UserHandle> profiles = q1Var.f6077p.getProfiles();
        gi.k.l(profiles, "launcherApps.profiles");
        for (UserHandle userHandle : profiles) {
            List<LauncherActivityInfo> activityList = q1Var.f6077p.getActivityList(null, userHandle);
            gi.k.l(activityList, "launcherApps.getActivityList(null, user)");
            for (LauncherActivityInfo launcherActivityInfo : activityList) {
                gi.k.l(launcherActivityInfo, "info");
                gi.k.l(userHandle, "user");
                q1.a(q1Var, launcherActivityInfo, userHandle);
            }
            gi.k.l(userHandle, "user");
            q1Var.e(null, userHandle);
        }
        return mm.n.f17980a;
    }
}
