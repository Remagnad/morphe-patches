package com.honeyspace.core.repository;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.SettingsKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f5836e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g0 f5837h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ SettingsKey f5838i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(g0 g0Var, SettingsKey settingsKey, Continuation continuation) {
        super(2, continuation);
        this.f5837h = g0Var;
        this.f5838i = settingsKey;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a0 a0Var = new a0(this.f5837h, this.f5838i, continuation);
        a0Var.f5836e = obj;
        return a0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a0 a0Var = (a0) create(obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        a0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.f5837h, "Setting " + this.f5838i + " changed to " + this.f5836e);
        return mm.n.f17980a;
    }
}
