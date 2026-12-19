package dj;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f8950e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f8951h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8952i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(y yVar, Continuation continuation) {
        super(continuation);
        this.f8951h = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8950e = obj;
        this.f8952i |= Integer.MIN_VALUE;
        return this.f8951h.c(0, 0, null, this);
    }
}
