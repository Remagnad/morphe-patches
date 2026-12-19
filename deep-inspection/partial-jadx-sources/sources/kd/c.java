package kd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f16452e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f16453h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f16454i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ d f16455j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f16456k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(d dVar, Continuation continuation) {
        super(continuation);
        this.f16455j = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f16454i = obj;
        this.f16456k |= Integer.MIN_VALUE;
        return this.f16455j.c(false, false, 0, this);
    }
}
