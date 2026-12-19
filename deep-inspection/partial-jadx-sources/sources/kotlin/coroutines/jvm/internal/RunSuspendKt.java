package kotlin.coroutines.jvm.internal;

import gi.k;
import kotlin.coroutines.ContinuationKt;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class RunSuspendKt {
    public static final void runSuspend(c cVar) {
        k.m(cVar, "block");
        RunSuspend runSuspend = new RunSuspend();
        ContinuationKt.startCoroutine(cVar, runSuspend);
        runSuspend.await();
    }
}
