package jb;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15164e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d f15165h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f15166i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(d dVar, Continuation continuation) {
        super(continuation);
        this.f15165h = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15164e = obj;
        this.f15166i |= Integer.MIN_VALUE;
        return this.f15165h.d(null, null, this);
    }
}
