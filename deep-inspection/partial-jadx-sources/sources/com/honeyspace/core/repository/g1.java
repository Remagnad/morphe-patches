package com.honeyspace.core.repository;

import android.content.Context;
import android.content.pm.LauncherApps;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class g1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5944e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f5945h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f5946i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ h1 f5947j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(Context context, h1 h1Var, Continuation continuation) {
        super(2, continuation);
        this.f5946i = context;
        this.f5947j = h1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g1 g1Var = new g1(this.f5946i, this.f5947j, continuation);
        g1Var.f5945h = obj;
        return g1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g1) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f5944e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f5945h;
            Object systemService = this.f5946i.getSystemService((Class<Object>) LauncherApps.class);
            gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
            LauncherApps launcherApps = (LauncherApps) systemService;
            h1 h1Var = this.f5947j;
            f1 f1Var = new f1(h1Var, producerScope);
            LogTagBuildersKt.info(h1Var, "register callback");
            launcherApps.registerCallback(f1Var);
            p8.t tVar = new p8.t(h1Var, launcherApps, i10, f1Var);
            this.f5944e = 1;
            if (ProduceKt.awaitClose(producerScope, tVar, this) == coroutine_suspended) {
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
