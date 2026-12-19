package kotlinx.coroutines.internal;

import android.support.v4.media.e;
import dn.n;
import gi.k;
import java.util.ArrayDeque;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.BaseContinuationImpl;
import kotlin.coroutines.jvm.internal.CoroutineStackFrame;
import kotlinx.coroutines.CopyableThrowable;
import mm.f;
import mm.h;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class StackTraceRecoveryKt {
    private static final String baseContinuationImplClass = "kotlin.coroutines.jvm.internal.BaseContinuationImpl";
    private static final String baseContinuationImplClassName;
    private static final String stackTraceRecoveryClass = "kotlinx.coroutines.internal.StackTraceRecoveryKt";
    private static final String stackTraceRecoveryClassName;

    static {
        Object objN;
        Object objN2;
        try {
            objN = BaseContinuationImpl.class.getCanonicalName();
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        if (h.a(objN) != null) {
            objN = baseContinuationImplClass;
        }
        baseContinuationImplClassName = (String) objN;
        try {
            objN2 = StackTraceRecoveryKt.class.getCanonicalName();
        } catch (Throwable th3) {
            objN2 = a.n(th3);
        }
        if (h.a(objN2) != null) {
            objN2 = stackTraceRecoveryClass;
        }
        stackTraceRecoveryClassName = (String) objN2;
    }

    public static /* synthetic */ void CoroutineStackFrame$annotations() {
    }

    public static /* synthetic */ void StackTraceElement$annotations() {
    }

    public static final StackTraceElement artificialFrame(String str) {
        return new StackTraceElement(e.q("\b\b\b(", str), "\b", "\b", -1);
    }

    private static final <E extends Throwable> f causeAndStacktrace(E e3) {
        f fVar;
        boolean z2;
        Throwable cause = e3.getCause();
        if (cause == null || !k.d(cause.getClass(), e3.getClass())) {
            fVar = new f(e3, new StackTraceElement[0]);
        } else {
            StackTraceElement[] stackTrace = e3.getStackTrace();
            int length = stackTrace.length;
            int i6 = 0;
            while (true) {
                if (i6 >= length) {
                    z2 = false;
                    break;
                }
                if (isArtificial(stackTrace[i6])) {
                    z2 = true;
                    break;
                }
                i6++;
            }
            if (z2) {
                return new f(cause, stackTrace);
            }
            fVar = new f(e3, new StackTraceElement[0]);
        }
        return fVar;
    }

    private static final <E extends Throwable> E createFinalException(E e3, E e10, ArrayDeque<StackTraceElement> arrayDeque) {
        arrayDeque.addFirst(artificialFrame("Coroutine boundary"));
        StackTraceElement[] stackTrace = e3.getStackTrace();
        int iFrameIndex = frameIndex(stackTrace, baseContinuationImplClassName);
        int i6 = 0;
        if (iFrameIndex == -1) {
            Object[] array = arrayDeque.toArray(new StackTraceElement[0]);
            if (array == null) {
                throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
            }
            e10.setStackTrace((StackTraceElement[]) array);
            return e10;
        }
        StackTraceElement[] stackTraceElementArr = new StackTraceElement[arrayDeque.size() + iFrameIndex];
        for (int i10 = 0; i10 < iFrameIndex; i10++) {
            stackTraceElementArr[i10] = stackTrace[i10];
        }
        Iterator<StackTraceElement> it = arrayDeque.iterator();
        while (it.hasNext()) {
            stackTraceElementArr[i6 + iFrameIndex] = it.next();
            i6++;
        }
        e10.setStackTrace(stackTraceElementArr);
        return e10;
    }

    private static final ArrayDeque<StackTraceElement> createStackTrace(CoroutineStackFrame coroutineStackFrame) {
        ArrayDeque<StackTraceElement> arrayDeque = new ArrayDeque<>();
        StackTraceElement stackTraceElement = coroutineStackFrame.getStackTraceElement();
        if (stackTraceElement != null) {
            arrayDeque.add(stackTraceElement);
        }
        while (true) {
            coroutineStackFrame = coroutineStackFrame.getCallerFrame();
            if (coroutineStackFrame == null) {
                return arrayDeque;
            }
            StackTraceElement stackTraceElement2 = coroutineStackFrame.getStackTraceElement();
            if (stackTraceElement2 != null) {
                arrayDeque.add(stackTraceElement2);
            }
        }
    }

    private static final boolean elementWiseEquals(StackTraceElement stackTraceElement, StackTraceElement stackTraceElement2) {
        return stackTraceElement.getLineNumber() == stackTraceElement2.getLineNumber() && k.d(stackTraceElement.getMethodName(), stackTraceElement2.getMethodName()) && k.d(stackTraceElement.getFileName(), stackTraceElement2.getFileName()) && k.d(stackTraceElement.getClassName(), stackTraceElement2.getClassName());
    }

    private static final int frameIndex(StackTraceElement[] stackTraceElementArr, String str) {
        int length = stackTraceElementArr.length;
        for (int i6 = 0; i6 < length; i6++) {
            if (k.d(str, stackTraceElementArr[i6].getClassName())) {
                return i6;
            }
        }
        return -1;
    }

    public static final void initCause(Throwable th2, Throwable th3) {
        th2.initCause(th3);
    }

    public static final boolean isArtificial(StackTraceElement stackTraceElement) {
        return n.F0(stackTraceElement.getClassName(), "\b\b\b");
    }

    private static final void mergeRecoveredTraces(StackTraceElement[] stackTraceElementArr, ArrayDeque<StackTraceElement> arrayDeque) {
        int length = stackTraceElementArr.length;
        int i6 = 0;
        while (true) {
            if (i6 >= length) {
                i6 = -1;
                break;
            } else if (isArtificial(stackTraceElementArr[i6])) {
                break;
            } else {
                i6++;
            }
        }
        int i10 = i6 + 1;
        int length2 = stackTraceElementArr.length - 1;
        if (i10 > length2) {
            return;
        }
        while (true) {
            if (elementWiseEquals(stackTraceElementArr[length2], arrayDeque.getLast())) {
                arrayDeque.removeLast();
            }
            arrayDeque.addFirst(stackTraceElementArr[length2]);
            if (length2 == i10) {
                return;
            } else {
                length2--;
            }
        }
    }

    public static final Object recoverAndThrow(Throwable th2, Continuation<?> continuation) throws Throwable {
        throw th2;
    }

    private static final Object recoverAndThrow$$forInline(Throwable th2, Continuation<?> continuation) throws Throwable {
        throw th2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final <E extends Throwable> E recoverFromStackFrame(E e3, CoroutineStackFrame coroutineStackFrame) {
        f fVarCauseAndStacktrace = causeAndStacktrace(e3);
        Throwable th2 = (Throwable) fVarCauseAndStacktrace.f17966e;
        StackTraceElement[] stackTraceElementArr = (StackTraceElement[]) fVarCauseAndStacktrace.f17967h;
        Throwable thTryCopyAndVerify = tryCopyAndVerify(th2);
        if (thTryCopyAndVerify == null) {
            return e3;
        }
        ArrayDeque<StackTraceElement> arrayDequeCreateStackTrace = createStackTrace(coroutineStackFrame);
        if (arrayDequeCreateStackTrace.isEmpty()) {
            return e3;
        }
        if (th2 != e3) {
            mergeRecoveredTraces(stackTraceElementArr, arrayDequeCreateStackTrace);
        }
        return (E) createFinalException(th2, thTryCopyAndVerify, arrayDequeCreateStackTrace);
    }

    public static final <E extends Throwable> E recoverStackTrace(E e3) {
        return e3;
    }

    private static final <E extends Throwable> E sanitizeStackTrace(E e3) {
        StackTraceElement[] stackTrace = e3.getStackTrace();
        int length = stackTrace.length;
        int iFrameIndex = frameIndex(stackTrace, stackTraceRecoveryClassName);
        int i6 = iFrameIndex + 1;
        int iFrameIndex2 = frameIndex(stackTrace, baseContinuationImplClassName);
        int i10 = 0;
        int i11 = (length - iFrameIndex) - (iFrameIndex2 == -1 ? 0 : length - iFrameIndex2);
        StackTraceElement[] stackTraceElementArr = new StackTraceElement[i11];
        while (i10 < i11) {
            stackTraceElementArr[i10] = i10 == 0 ? artificialFrame("Coroutine boundary") : stackTrace[(i6 + i10) - 1];
            i10++;
        }
        e3.setStackTrace(stackTraceElementArr);
        return e3;
    }

    private static final <E extends Throwable> E tryCopyAndVerify(E e3) {
        E e10 = (E) ExceptionsConstructorKt.tryCopyException(e3);
        if (e10 == null) {
            return null;
        }
        if ((e3 instanceof CopyableThrowable) || k.d(e10.getMessage(), e3.getMessage())) {
            return e10;
        }
        return null;
    }

    public static final <E extends Throwable> E unwrap(E e3) {
        return e3;
    }

    public static final <E extends Throwable> E unwrapImpl(E e3) {
        E e10 = (E) e3.getCause();
        if (e10 != null && k.d(e10.getClass(), e3.getClass())) {
            boolean z2 = false;
            for (StackTraceElement stackTraceElement : e3.getStackTrace()) {
                if (isArtificial(stackTraceElement)) {
                    z2 = true;
                    break;
                }
            }
            if (z2) {
                return e10;
            }
        }
        return e3;
    }

    public static final <E extends Throwable> E recoverStackTrace(E e3, Continuation<?> continuation) {
        return e3;
    }
}
