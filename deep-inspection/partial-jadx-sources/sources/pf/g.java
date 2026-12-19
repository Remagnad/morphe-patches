package pf;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20076e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f20077h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k2.d f20078i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(k2.d dVar, Continuation continuation) {
        super(continuation);
        this.f20078i = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20076e = obj;
        this.f20077h |= Integer.MIN_VALUE;
        return this.f20078i.emit(null, this);
    }
}
