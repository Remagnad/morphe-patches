package com.honeyspace.core.repository;

import android.content.pm.LauncherApps;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f5950e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f5951h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5952i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ j f5953j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(j jVar, Continuation continuation) {
        super(2, continuation);
        this.f5953j = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f5953j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        j jVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5952i;
        j jVar2 = this.f5953j;
        try {
            if (i6 == 0) {
                uh.a.l0(obj);
                List<UserHandle> profiles = ((LauncherApps) jVar2.f5974e.getSystemService(LauncherApps.class)).getProfiles();
                gi.k.l(profiles, "launcherApps.profiles");
                it = profiles.iterator();
                jVar = jVar2;
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it = this.f5951h;
                jVar = this.f5950e;
                uh.a.l0(obj);
            }
            while (it.hasNext()) {
                UserHandle userHandle = (UserHandle) it.next();
                gi.k.l(userHandle, "it");
                this.f5950e = jVar;
                this.f5951h = it;
                this.f5952i = 1;
                if (jVar.updateDeepShortcutPinnedState(userHandle, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } catch (Exception e3) {
            LogTagBuildersKt.warn(jVar2, "Error occurred during sanitize deep shortcut : " + e3);
        }
        return mm.n.f17980a;
    }
}
