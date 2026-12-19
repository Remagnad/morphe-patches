package kotlinx.coroutines.debug.internal;

import java.lang.ref.ReferenceQueue;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes2.dex */
public final class HashedWeakRef<T> extends WeakReference<T> {
    public final int hash;

    public HashedWeakRef(T t10, ReferenceQueue<T> referenceQueue) {
        super(t10, referenceQueue);
        this.hash = t10 != null ? t10.hashCode() : 0;
    }
}
