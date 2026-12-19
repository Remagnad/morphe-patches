package kotlinx.coroutines.internal;

import android.support.v4.media.e;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineExceptionHandlerKt;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class OnUndeliveredElementKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.internal.OnUndeliveredElementKt$bindCancellationFun$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        final /* synthetic */ CoroutineContext $context;
        final /* synthetic */ E $element;
        final /* synthetic */ c $this_bindCancellationFun;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(c cVar, E e3, CoroutineContext coroutineContext) {
            super(1);
            this.$this_bindCancellationFun = cVar;
            this.$element = e3;
            this.$context = coroutineContext;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Throwable) obj);
            return n.f17980a;
        }

        public final void invoke(Throwable th2) {
            OnUndeliveredElementKt.callUndeliveredElement(this.$this_bindCancellationFun, this.$element, this.$context);
        }
    }

    public static final <E> c bindCancellationFun(c cVar, E e3, CoroutineContext coroutineContext) {
        return new AnonymousClass1(cVar, e3, coroutineContext);
    }

    public static final <E> void callUndeliveredElement(c cVar, E e3, CoroutineContext coroutineContext) {
        UndeliveredElementException undeliveredElementExceptionCallUndeliveredElementCatchingException = callUndeliveredElementCatchingException(cVar, e3, null);
        if (undeliveredElementExceptionCallUndeliveredElementCatchingException != null) {
            CoroutineExceptionHandlerKt.handleCoroutineException(coroutineContext, undeliveredElementExceptionCallUndeliveredElementCatchingException);
        }
    }

    public static final <E> UndeliveredElementException callUndeliveredElementCatchingException(c cVar, E e3, UndeliveredElementException undeliveredElementException) {
        try {
            cVar.invoke(e3);
        } catch (Throwable th2) {
            if (undeliveredElementException == null || undeliveredElementException.getCause() == th2) {
                return new UndeliveredElementException(e.p("Exception in undelivered element handler for ", e3), th2);
            }
            k9.c.b(undeliveredElementException, th2);
        }
        return undeliveredElementException;
    }

    public static /* synthetic */ UndeliveredElementException callUndeliveredElementCatchingException$default(c cVar, Object obj, UndeliveredElementException undeliveredElementException, int i6, Object obj2) {
        if ((i6 & 2) != 0) {
            undeliveredElementException = null;
        }
        return callUndeliveredElementCatchingException(cVar, obj, undeliveredElementException);
    }
}
