package kotlinx.coroutines.flow;

import com.google.api.client.http.HttpStatusCodes;
import gi.k;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.internal.AbstractSharedFlow;
import kotlinx.coroutines.flow.internal.FusibleFlow;
import kotlinx.coroutines.flow.internal.NullSurrogateKt;
import kotlinx.coroutines.internal.Symbol;
import mm.n;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
final class StateFlowImpl<T> extends AbstractSharedFlow<StateFlowSlot> implements MutableStateFlow<T>, CancellableFlow<T>, FusibleFlow<T> {
    private volatile /* synthetic */ Object _state;
    private int sequence;

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.StateFlowImpl$collect$1, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.StateFlowImpl", f = "StateFlow.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2}, l = {386, 398, HttpStatusCodes.STATUS_CODE_FORBIDDEN}, m = "collect", n = {"this", "collector", "slot", "this", "collector", "slot", "collectorJob", "newState", "this", "collector", "slot", "collectorJob", "oldState"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ StateFlowImpl<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(StateFlowImpl<T> stateFlowImpl, Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
            this.this$0 = stateFlowImpl;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.collect(null, this);
        }
    }

    public StateFlowImpl(Object obj) {
        this._state = obj;
    }

    public static /* synthetic */ void getValue$annotations() {
    }

    private final boolean updateState(Object obj, Object obj2) {
        int i6;
        StateFlowSlot[] slots;
        getSlots();
        synchronized (this) {
            Object obj3 = this._state;
            if (obj != null && !k.d(obj3, obj)) {
                return false;
            }
            if (k.d(obj3, obj2)) {
                return true;
            }
            this._state = obj2;
            int i10 = this.sequence;
            if ((i10 & 1) != 0) {
                this.sequence = i10 + 2;
                return true;
            }
            int i11 = i10 + 1;
            this.sequence = i11;
            StateFlowSlot[] slots2 = getSlots();
            while (true) {
                StateFlowSlot[] stateFlowSlotArr = slots2;
                if (stateFlowSlotArr != null) {
                    for (StateFlowSlot stateFlowSlot : stateFlowSlotArr) {
                        if (stateFlowSlot != null) {
                            stateFlowSlot.makePending();
                        }
                    }
                }
                synchronized (this) {
                    i6 = this.sequence;
                    if (i6 == i11) {
                        this.sequence = i11 + 1;
                        return true;
                    }
                    slots = getSlots();
                }
                slots2 = slots;
                i11 = i6;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00ab A[Catch: all -> 0x00ee, TryCatch #1 {all -> 0x00ee, blocks: (B:33:0x00a7, B:35:0x00ab, B:37:0x00b0, B:48:0x00d5, B:50:0x00db, B:39:0x00b6, B:43:0x00bd, B:24:0x0074, B:32:0x0098, B:27:0x0082, B:29:0x0086), top: B:58:0x0024 }] */
    /* JADX WARN: Code duplicated, block: B:37:0x00b0 A[Catch: all -> 0x00ee, TryCatch #1 {all -> 0x00ee, blocks: (B:33:0x00a7, B:35:0x00ab, B:37:0x00b0, B:48:0x00d5, B:50:0x00db, B:39:0x00b6, B:43:0x00bd, B:24:0x0074, B:32:0x0098, B:27:0x0082, B:29:0x0086), top: B:58:0x0024 }] */
    /* JADX WARN: Code duplicated, block: B:48:0x00d5 A[Catch: all -> 0x00ee, PHI: r2 r6 r10 r11 r12
      0x00d5: PHI (r2v6 ??) = (r2v22 ??), (r2v23 ??) binds: [B:47:0x00d3, B:38:0x00b4] A[DONT_GENERATE, DONT_INLINE]
      0x00d5: PHI (r6v2 ??) = (r6v13 ??), (r6v14 ??) binds: [B:47:0x00d3, B:38:0x00b4] A[DONT_GENERATE, DONT_INLINE]
      0x00d5: PHI (r10v6 'this' kotlinx.coroutines.flow.StateFlowImpl<T>) = (r10v5 'this' kotlinx.coroutines.flow.StateFlowImpl<T>), (r10v7 'this' kotlinx.coroutines.flow.StateFlowImpl<T>) binds: [B:47:0x00d3, B:38:0x00b4] A[DONT_GENERATE, DONT_INLINE]
      0x00d5: PHI (r11v3 kotlinx.coroutines.Job) = (r11v2 kotlinx.coroutines.Job), (r11v4 kotlinx.coroutines.Job) binds: [B:47:0x00d3, B:38:0x00b4] A[DONT_GENERATE, DONT_INLINE]
      0x00d5: PHI (r12v8 java.lang.Object) = (r12v7 java.lang.Object), (r12v9 java.lang.Object) binds: [B:47:0x00d3, B:38:0x00b4] A[DONT_GENERATE, DONT_INLINE], TryCatch #1 {all -> 0x00ee, blocks: (B:33:0x00a7, B:35:0x00ab, B:37:0x00b0, B:48:0x00d5, B:50:0x00db, B:39:0x00b6, B:43:0x00bd, B:24:0x0074, B:32:0x0098, B:27:0x0082, B:29:0x0086), top: B:58:0x0024 }] */
    /* JADX WARN: Code duplicated, block: B:50:0x00db A[Catch: all -> 0x00ee, TRY_LEAVE, TryCatch #1 {all -> 0x00ee, blocks: (B:33:0x00a7, B:35:0x00ab, B:37:0x00b0, B:48:0x00d5, B:50:0x00db, B:39:0x00b6, B:43:0x00bd, B:24:0x0074, B:32:0x0098, B:27:0x0082, B:29:0x0086), top: B:58:0x0024 }] */
    /* JADX WARN: Code duplicated, block: B:52:0x00ed A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v19 */
    /* JADX WARN: Type inference failed for: r2v2, types: [kotlinx.coroutines.flow.internal.AbstractSharedFlowSlot] */
    /* JADX WARN: Type inference failed for: r2v20 */
    /* JADX WARN: Type inference failed for: r2v21 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v24 */
    /* JADX WARN: Type inference failed for: r2v25 */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6, types: [java.lang.Object, kotlinx.coroutines.flow.StateFlowSlot] */
    /* JADX WARN: Type inference failed for: r2v7, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v10 */
    /* JADX WARN: Type inference failed for: r6v11 */
    /* JADX WARN: Type inference failed for: r6v12 */
    /* JADX WARN: Type inference failed for: r6v13 */
    /* JADX WARN: Type inference failed for: r6v14 */
    /* JADX WARN: Type inference failed for: r6v15 */
    /* JADX WARN: Type inference failed for: r6v16 */
    /* JADX WARN: Type inference failed for: r6v2, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r6v3, types: [java.lang.Object, kotlinx.coroutines.flow.FlowCollector] */
    /* JADX WARN: Type inference failed for: r6v5 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:49:0x00d9 -> B:33:0x00a7). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:51:0x00eb -> B:33:0x00a7). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlinx.coroutines.flow.SharedFlow, kotlinx.coroutines.flow.Flow
    public java.lang.Object collect(kotlinx.coroutines.flow.FlowCollector<? super T> r11, kotlin.coroutines.Continuation<?> r12) {
        /*
            Method dump skipped, instruction units count: 245
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: kotlinx.coroutines.flow.StateFlowImpl.collect(kotlinx.coroutines.flow.FlowCollector, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow
    public boolean compareAndSet(T t10, T t11) {
        if (t10 == null) {
            t10 = (T) NullSurrogateKt.NULL;
        }
        if (t11 == null) {
            t11 = (T) NullSurrogateKt.NULL;
        }
        return updateState(t10, t11);
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow, kotlinx.coroutines.flow.FlowCollector
    public Object emit(T t10, Continuation<? super n> continuation) {
        setValue(t10);
        return n.f17980a;
    }

    @Override // kotlinx.coroutines.flow.internal.FusibleFlow
    public Flow<T> fuse(CoroutineContext coroutineContext, int i6, BufferOverflow bufferOverflow) {
        return StateFlowKt.fuseStateFlow(this, coroutineContext, i6, bufferOverflow);
    }

    @Override // kotlinx.coroutines.flow.SharedFlow
    public List<T> getReplayCache() {
        return a.O(getValue());
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow, kotlinx.coroutines.flow.StateFlow
    public T getValue() {
        Symbol symbol = NullSurrogateKt.NULL;
        T t10 = (T) this._state;
        if (t10 == symbol) {
            return null;
        }
        return t10;
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public void resetReplayCache() {
        throw new UnsupportedOperationException("MutableStateFlow.resetReplayCache is not supported");
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow
    public void setValue(T t10) {
        if (t10 == null) {
            t10 = (T) NullSurrogateKt.NULL;
        }
        updateState(null, t10);
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public boolean tryEmit(T t10) {
        setValue(t10);
        return true;
    }

    @Override // kotlinx.coroutines.flow.internal.AbstractSharedFlow
    public StateFlowSlot createSlot() {
        return new StateFlowSlot();
    }

    @Override // kotlinx.coroutines.flow.internal.AbstractSharedFlow
    public StateFlowSlot[] createSlotArray(int i6) {
        return new StateFlowSlot[i6];
    }
}
