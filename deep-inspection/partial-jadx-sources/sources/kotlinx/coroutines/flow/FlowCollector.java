package kotlinx.coroutines.flow;

import kotlin.coroutines.Continuation;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public interface FlowCollector<T> {
    Object emit(T t10, Continuation<? super n> continuation);
}
