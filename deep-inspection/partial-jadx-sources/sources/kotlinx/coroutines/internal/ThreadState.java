package kotlinx.coroutines.internal;

import gi.k;
import kotlin.coroutines.CoroutineContext;
import kotlinx.coroutines.ThreadContextElement;

/* JADX INFO: loaded from: classes2.dex */
final class ThreadState {
    public final CoroutineContext context;
    private final ThreadContextElement<Object>[] elements;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f16628i;
    private final Object[] values;

    public ThreadState(CoroutineContext coroutineContext, int i6) {
        this.context = coroutineContext;
        this.values = new Object[i6];
        this.elements = new ThreadContextElement[i6];
    }

    public final void append(ThreadContextElement<?> threadContextElement, Object obj) {
        Object[] objArr = this.values;
        int i6 = this.f16628i;
        objArr[i6] = obj;
        ThreadContextElement<Object>[] threadContextElementArr = this.elements;
        this.f16628i = i6 + 1;
        threadContextElementArr[i6] = threadContextElement;
    }

    public final void restore(CoroutineContext coroutineContext) {
        int length = this.elements.length - 1;
        if (length < 0) {
            return;
        }
        while (true) {
            int i6 = length - 1;
            ThreadContextElement<Object> threadContextElement = this.elements[length];
            k.j(threadContextElement);
            threadContextElement.restoreThreadContext(coroutineContext, this.values[length]);
            if (i6 < 0) {
                return;
            } else {
                length = i6;
            }
        }
    }
}
