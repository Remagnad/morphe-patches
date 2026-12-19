package com.honeyspace.core.repository;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class s extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t f6105e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f6106h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f6107i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ t f6108j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f6109k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(t tVar, Continuation continuation) {
        super(continuation);
        this.f6108j = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f6107i = obj;
        this.f6109k |= Integer.MIN_VALUE;
        return this.f6108j.e(this);
    }
}
