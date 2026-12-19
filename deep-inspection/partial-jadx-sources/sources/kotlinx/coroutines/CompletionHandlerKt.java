package kotlinx.coroutines;

import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class CompletionHandlerKt {
    public static final c getAsHandler(CancelHandlerBase cancelHandlerBase) {
        return cancelHandlerBase;
    }

    public static final void invokeIt(c cVar, Throwable th2) {
        cVar.invoke(th2);
    }

    public static final c getAsHandler(CompletionHandlerBase completionHandlerBase) {
        return completionHandlerBase;
    }
}
