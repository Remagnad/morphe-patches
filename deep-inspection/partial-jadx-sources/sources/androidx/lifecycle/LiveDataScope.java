package androidx.lifecycle;

import kotlin.coroutines.Continuation;
import kotlinx.coroutines.DisposableHandle;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public interface LiveDataScope<T> {
    Object emit(T t10, Continuation<? super n> continuation);

    Object emitSource(LiveData<T> liveData, Continuation<? super DisposableHandle> continuation);

    T getLatestValue();
}
