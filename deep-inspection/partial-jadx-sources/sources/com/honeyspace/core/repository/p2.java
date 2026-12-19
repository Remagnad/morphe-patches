package com.honeyspace.core.repository;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class p2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r2 f6061e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f6062h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ r2 f6063i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f6064j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p2(r2 r2Var, Continuation continuation) {
        super(continuation);
        this.f6063i = r2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f6062h = obj;
        this.f6064j |= Integer.MIN_VALUE;
        return this.f6063i.extract(null, this);
    }
}
