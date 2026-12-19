package kotlinx.coroutines.channels;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CoroutineContextKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Job;
import mm.n;
import um.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class ProduceKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ProduceKt$awaitClose$1, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.channels.ProduceKt", f = "Produce.kt", i = {0, 0}, l = {153}, m = "awaitClose", n = {"$this$awaitClose", "block"}, s = {"L$0", "L$1"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ProduceKt.awaitClose(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ProduceKt$awaitClose$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements a {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(0);
        }

        public final void invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            invoke();
            return n.f17980a;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final Object awaitClose(ProducerScope<?> producerScope, a aVar, Continuation<? super n> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i6 = anonymousClass1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                if (!(anonymousClass1.getContext().get(Job.Key) == producerScope)) {
                    throw new IllegalStateException("awaitClose() can only be invoked from the producer context".toString());
                }
                anonymousClass1.L$0 = producerScope;
                anonymousClass1.L$1 = aVar;
                anonymousClass1.label = 1;
                CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(anonymousClass1), 1);
                cancellableContinuationImpl.initCancellability();
                producerScope.invokeOnClose(new ProduceKt$awaitClose$4$1(cancellableContinuationImpl));
                Object result = cancellableContinuationImpl.getResult();
                if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    DebugProbesKt.probeCoroutineSuspended(anonymousClass1);
                }
                if (result == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                aVar = (a) anonymousClass1.L$1;
                uh.a.l0(obj);
            }
            aVar.mo181invoke();
            return n.f17980a;
        } catch (Throwable th2) {
            aVar.mo181invoke();
            throw th2;
        }
    }

    public static /* synthetic */ Object awaitClose$default(ProducerScope producerScope, a aVar, Continuation continuation, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            aVar = AnonymousClass2.INSTANCE;
        }
        return awaitClose(producerScope, aVar, continuation);
    }

    public static final <E> ReceiveChannel<E> produce(CoroutineScope coroutineScope, CoroutineContext coroutineContext, int i6, e eVar) {
        return produce(coroutineScope, coroutineContext, i6, BufferOverflow.SUSPEND, CoroutineStart.DEFAULT, null, eVar);
    }

    public static /* synthetic */ ReceiveChannel produce$default(CoroutineScope coroutineScope, CoroutineContext coroutineContext, int i6, e eVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            coroutineContext = EmptyCoroutineContext.INSTANCE;
        }
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        return produce(coroutineScope, coroutineContext, i6, eVar);
    }

    public static final <E> ReceiveChannel<E> produce(CoroutineScope coroutineScope, CoroutineContext coroutineContext, int i6, CoroutineStart coroutineStart, c cVar, e eVar) {
        return produce(coroutineScope, coroutineContext, i6, BufferOverflow.SUSPEND, coroutineStart, cVar, eVar);
    }

    public static final <E> ReceiveChannel<E> produce(CoroutineScope coroutineScope, CoroutineContext coroutineContext, int i6, BufferOverflow bufferOverflow, CoroutineStart coroutineStart, c cVar, e eVar) {
        ProducerCoroutine producerCoroutine = new ProducerCoroutine(CoroutineContextKt.newCoroutineContext(coroutineScope, coroutineContext), ChannelKt.Channel$default(i6, bufferOverflow, null, 4, null));
        if (cVar != null) {
            producerCoroutine.invokeOnCompletion(cVar);
        }
        producerCoroutine.start(coroutineStart, producerCoroutine, eVar);
        return producerCoroutine;
    }

    public static /* synthetic */ ReceiveChannel produce$default(CoroutineScope coroutineScope, CoroutineContext coroutineContext, int i6, CoroutineStart coroutineStart, c cVar, e eVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            coroutineContext = EmptyCoroutineContext.INSTANCE;
        }
        CoroutineContext coroutineContext2 = coroutineContext;
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        int i11 = i6;
        if ((i10 & 4) != 0) {
            coroutineStart = CoroutineStart.DEFAULT;
        }
        CoroutineStart coroutineStart2 = coroutineStart;
        if ((i10 & 8) != 0) {
            cVar = null;
        }
        return produce(coroutineScope, coroutineContext2, i11, coroutineStart2, cVar, eVar);
    }

    public static /* synthetic */ ReceiveChannel produce$default(CoroutineScope coroutineScope, CoroutineContext coroutineContext, int i6, BufferOverflow bufferOverflow, CoroutineStart coroutineStart, c cVar, e eVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            coroutineContext = EmptyCoroutineContext.INSTANCE;
        }
        CoroutineContext coroutineContext2 = coroutineContext;
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        int i11 = i6;
        if ((i10 & 4) != 0) {
            bufferOverflow = BufferOverflow.SUSPEND;
        }
        BufferOverflow bufferOverflow2 = bufferOverflow;
        if ((i10 & 8) != 0) {
            coroutineStart = CoroutineStart.DEFAULT;
        }
        CoroutineStart coroutineStart2 = coroutineStart;
        if ((i10 & 16) != 0) {
            cVar = null;
        }
        return produce(coroutineScope, coroutineContext2, i11, bufferOverflow2, coroutineStart2, cVar, eVar);
    }
}
