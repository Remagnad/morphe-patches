package kotlinx.coroutines;

import mm.h;

/* JADX INFO: loaded from: classes2.dex */
public final class CompletableDeferredKt {
    public static final <T> CompletableDeferred<T> CompletableDeferred(Job job) {
        return new CompletableDeferredImpl(job);
    }

    public static /* synthetic */ CompletableDeferred CompletableDeferred$default(Job job, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            job = null;
        }
        return CompletableDeferred(job);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> boolean completeWith(CompletableDeferred<T> completableDeferred, Object obj) {
        Throwable thA = h.a(obj);
        return thA == null ? completableDeferred.complete(obj) : completableDeferred.completeExceptionally(thA);
    }

    public static final <T> CompletableDeferred<T> CompletableDeferred(T t10) {
        CompletableDeferredImpl completableDeferredImpl = new CompletableDeferredImpl(null);
        completableDeferredImpl.complete(t10);
        return completableDeferredImpl;
    }
}
