package kotlinx.coroutines;

import cn.j;
import cn.m;
import gi.k;
import java.util.Iterator;
import java.util.List;
import java.util.ServiceLoader;
import k9.c;
import kotlin.coroutines.CoroutineContext;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public final class CoroutineExceptionHandlerImplKt {
    private static final List<CoroutineExceptionHandler> handlers;

    static {
        Iterator it = ServiceLoader.load(CoroutineExceptionHandler.class, CoroutineExceptionHandler.class.getClassLoader()).iterator();
        k.m(it, "<this>");
        b1 b1Var = new b1(5, it);
        boolean z2 = b1Var instanceof cn.a;
        j aVar = b1Var;
        if (!z2) {
            aVar = new cn.a(b1Var);
        }
        handlers = m.H0(aVar);
    }

    public static final void handleCoroutineExceptionImpl(CoroutineContext coroutineContext, Throwable th2) {
        Iterator<CoroutineExceptionHandler> it = handlers.iterator();
        while (it.hasNext()) {
            try {
                it.next().handleException(coroutineContext, th2);
            } catch (Throwable th3) {
                Thread threadCurrentThread = Thread.currentThread();
                threadCurrentThread.getUncaughtExceptionHandler().uncaughtException(threadCurrentThread, CoroutineExceptionHandlerKt.handlerException(th2, th3));
            }
        }
        Thread threadCurrentThread2 = Thread.currentThread();
        try {
            c.b(th2, new DiagnosticCoroutineContextException(coroutineContext));
        } catch (Throwable th4) {
            uh.a.n(th4);
        }
        threadCurrentThread2.getUncaughtExceptionHandler().uncaughtException(threadCurrentThread2, th2);
    }
}
