package com.honeyspace.core.repository;

import android.content.pm.LauncherApps;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.concurrent.Executors;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class v0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f6158e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f6159h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ w0 f6160i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(w0 w0Var, Continuation continuation) {
        super(2, continuation);
        this.f6160i = w0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v0 v0Var = new v0(this.f6160i, continuation);
        v0Var.f6159h = obj;
        return v0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v0) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f6158e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f6159h;
            w0 w0Var = this.f6160i;
            Object systemService = w0Var.f6166h.getSystemService((Class<Object>) LauncherApps.class);
            gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
            LauncherApps launcherApps = (LauncherApps) systemService;
            u0 u0Var = new u0(w0Var, producerScope);
            LogTagBuildersKt.info(w0Var, "register callback");
            launcherApps.registerPackageInstallerSessionCallback(Executors.newSingleThreadExecutor(), u0Var);
            i1.a aVar = new i1.a(3, launcherApps, u0Var);
            this.f6158e = 1;
            if (ProduceKt.awaitClose(producerScope, aVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
