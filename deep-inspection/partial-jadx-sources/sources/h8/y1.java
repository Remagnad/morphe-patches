package h8;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public abstract class y1 implements MutableSharedFlow {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12897e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MutableSharedFlow f12898h;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ y1(int i6, int i10, int i11, BufferOverflow bufferOverflow) {
        this(i6, i10, bufferOverflow, 0);
        this.f12897e = i11;
        if (i11 != 1) {
        } else {
            this(i6, i10, bufferOverflow, 1);
        }
    }

    @Override // kotlinx.coroutines.flow.SharedFlow, kotlinx.coroutines.flow.Flow
    public final Object collect(FlowCollector flowCollector, Continuation continuation) {
        int i6 = this.f12897e;
        MutableSharedFlow mutableSharedFlow = this.f12898h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableSharedFlow.collect(flowCollector, continuation);
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow, kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        int i6 = this.f12897e;
        MutableSharedFlow mutableSharedFlow = this.f12898h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableSharedFlow.emit(obj, continuation);
    }

    @Override // kotlinx.coroutines.flow.SharedFlow
    public final List getReplayCache() {
        int i6 = this.f12897e;
        MutableSharedFlow mutableSharedFlow = this.f12898h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableSharedFlow.getReplayCache();
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public final StateFlow getSubscriptionCount() {
        int i6 = this.f12897e;
        MutableSharedFlow mutableSharedFlow = this.f12898h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableSharedFlow.getSubscriptionCount();
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public final void resetReplayCache() {
        int i6 = this.f12897e;
        MutableSharedFlow mutableSharedFlow = this.f12898h;
        switch (i6) {
            case 0:
                mutableSharedFlow.resetReplayCache();
                break;
            default:
                mutableSharedFlow.resetReplayCache();
                break;
        }
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public final boolean tryEmit(Object obj) {
        int i6 = this.f12897e;
        MutableSharedFlow mutableSharedFlow = this.f12898h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableSharedFlow.tryEmit(obj);
    }

    public y1(int i6, int i10, BufferOverflow bufferOverflow, int i11) {
        this.f12897e = i11;
        if (i11 != 1) {
            this.f12898h = SharedFlowKt.MutableSharedFlow(i6, i10, bufferOverflow);
        } else {
            this.f12898h = SharedFlowKt.MutableSharedFlow(i6, i10, bufferOverflow);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ y1(int i6, int i10, int i11) {
        this.f12897e = i11;
        int i12 = 0;
        int i13 = 1;
        if (i11 != 1) {
            this((i10 & 1) != 0 ? 0 : i6, (i10 & 2) == 0 ? 0 : 64, i12, (i10 & 4) != 0 ? BufferOverflow.SUSPEND : null);
        } else {
            this((i10 & 1) != 0 ? 0 : i6, (i10 & 2) != 0 ? 64 : 0, i13, (i10 & 4) != 0 ? BufferOverflow.SUSPEND : null);
        }
    }
}
