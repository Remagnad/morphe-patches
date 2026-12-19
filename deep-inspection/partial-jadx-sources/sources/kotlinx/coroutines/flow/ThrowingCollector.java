package kotlinx.coroutines.flow;

import kotlin.coroutines.Continuation;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class ThrowingCollector implements FlowCollector<Object> {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Throwable f16624e;

    public ThrowingCollector(Throwable th2) {
        this.f16624e = th2;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public Object emit(Object obj, Continuation<? super n> continuation) throws Throwable {
        throw this.f16624e;
    }
}
