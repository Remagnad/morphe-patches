package kotlinx.coroutines.flow.internal;

import kotlin.coroutines.Continuation;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public abstract class AbstractSharedFlowSlot<F> {
    public abstract boolean allocateLocked(F f10);

    public abstract Continuation<n>[] freeLocked(F f10);
}
