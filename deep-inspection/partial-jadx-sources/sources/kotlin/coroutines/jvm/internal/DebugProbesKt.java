package kotlin.coroutines.jvm.internal;

import gi.k;
import kotlin.coroutines.Continuation;

/* JADX WARN: Classes with same name are omitted, all sources:
  classes2.dex
  oneui-home-15.1.03.75.apk:DebugProbesKt.bin
 */
/* JADX INFO: loaded from: classes2.dex */
public final class DebugProbesKt {
    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> Continuation<T> probeCoroutineCreated(Continuation<? super T> continuation) {
        k.m(continuation, "completion");
        return continuation;
    }

    public static final void probeCoroutineResumed(Continuation<?> continuation) {
        k.m(continuation, "frame");
    }

    public static final void probeCoroutineSuspended(Continuation<?> continuation) {
        k.m(continuation, "frame");
    }
}
