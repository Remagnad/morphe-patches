package kotlinx.coroutines;

import kotlin.coroutines.CoroutineContext;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public interface ThreadContextElement<S> extends CoroutineContext.Element {

    public static final class DefaultImpls {
        public static <S, R> R fold(ThreadContextElement<S> threadContextElement, R r10, e eVar) {
            return (R) CoroutineContext.Element.DefaultImpls.fold(threadContextElement, r10, eVar);
        }

        public static <S, E extends CoroutineContext.Element> E get(ThreadContextElement<S> threadContextElement, CoroutineContext.Key<E> key) {
            return (E) CoroutineContext.Element.DefaultImpls.get(threadContextElement, key);
        }

        public static <S> CoroutineContext minusKey(ThreadContextElement<S> threadContextElement, CoroutineContext.Key<?> key) {
            return CoroutineContext.Element.DefaultImpls.minusKey(threadContextElement, key);
        }

        public static <S> CoroutineContext plus(ThreadContextElement<S> threadContextElement, CoroutineContext coroutineContext) {
            return CoroutineContext.Element.DefaultImpls.plus(threadContextElement, coroutineContext);
        }
    }

    void restoreThreadContext(CoroutineContext coroutineContext, S s10);

    S updateThreadContext(CoroutineContext coroutineContext);
}
