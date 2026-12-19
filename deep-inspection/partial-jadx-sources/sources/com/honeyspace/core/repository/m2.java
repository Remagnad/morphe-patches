package com.honeyspace.core.repository;

import android.content.pm.LauncherApps;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o2 f6018e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m2(o2 o2Var, Continuation continuation) {
        super(2, continuation);
        this.f6018e = o2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m2(this.f6018e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m2 m2Var = (m2) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        m2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.f6018e, "start loading");
        o2 o2Var = this.f6018e;
        synchronized (o2Var.f6050l) {
            o2Var.f6050l.clear();
            LauncherApps.ShortcutQuery shortcutQuery = new LauncherApps.ShortcutQuery();
            shortcutQuery.setQueryFlags(11);
            List<UserHandle> userProfiles = o2Var.f6049k.getUserProfiles();
            gi.k.l(userProfiles, "userManager.userProfiles");
            for (UserHandle userHandle : userProfiles) {
                gi.k.l(userHandle, "it");
                o2Var.b(shortcutQuery, userHandle);
            }
        }
        LogTagBuildersKt.info(this.f6018e, "end loading");
        return mm.n.f17980a;
    }
}
