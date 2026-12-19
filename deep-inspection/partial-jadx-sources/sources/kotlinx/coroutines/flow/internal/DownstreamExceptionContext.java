package kotlinx.coroutines.flow.internal;

import kotlin.coroutines.CoroutineContext;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class DownstreamExceptionContext implements CoroutineContext {
    private final /* synthetic */ CoroutineContext $$delegate_0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Throwable f16625e;

    public DownstreamExceptionContext(Throwable th2, CoroutineContext coroutineContext) {
        this.f16625e = th2;
        this.$$delegate_0 = coroutineContext;
    }

    @Override // kotlin.coroutines.CoroutineContext
    public <R> R fold(R r10, e eVar) {
        return (R) this.$$delegate_0.fold(r10, eVar);
    }

    @Override // kotlin.coroutines.CoroutineContext
    public <E extends CoroutineContext.Element> E get(CoroutineContext.Key<E> key) {
        return (E) this.$$delegate_0.get(key);
    }

    @Override // kotlin.coroutines.CoroutineContext
    public CoroutineContext minusKey(CoroutineContext.Key<?> key) {
        return this.$$delegate_0.minusKey(key);
    }

    @Override // kotlin.coroutines.CoroutineContext
    public CoroutineContext plus(CoroutineContext coroutineContext) {
        return this.$$delegate_0.plus(coroutineContext);
    }
}
