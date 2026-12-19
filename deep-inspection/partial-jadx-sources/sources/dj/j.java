package dj;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f8987e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f8988h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8989i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(y yVar, Continuation continuation) {
        super(continuation);
        this.f8988h = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8987e = obj;
        this.f8989i |= Integer.MIN_VALUE;
        return this.f8988h.f(null, null, this);
    }
}
