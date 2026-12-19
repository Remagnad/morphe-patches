package h8;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes.dex */
public abstract class p2 implements MutableStateFlow {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12851e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MutableStateFlow f12852h;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ p2(Object obj, int i6) {
        this(0, obj);
        this.f12851e = i6;
        if (i6 != 1) {
        } else {
            this(1, obj);
        }
    }

    @Override // kotlinx.coroutines.flow.SharedFlow, kotlinx.coroutines.flow.Flow
    public final Object collect(FlowCollector flowCollector, Continuation continuation) {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableStateFlow.collect(flowCollector, continuation);
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow
    public final boolean compareAndSet(Object obj, Object obj2) {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableStateFlow.compareAndSet(obj, obj2);
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow, kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableStateFlow.emit(obj, continuation);
    }

    @Override // kotlinx.coroutines.flow.SharedFlow
    public final List getReplayCache() {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableStateFlow.getReplayCache();
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public final StateFlow getSubscriptionCount() {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableStateFlow.getSubscriptionCount();
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow, kotlinx.coroutines.flow.StateFlow
    public final Object getValue() {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableStateFlow.getValue();
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public final void resetReplayCache() {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                mutableStateFlow.resetReplayCache();
                break;
            default:
                mutableStateFlow.resetReplayCache();
                break;
        }
    }

    @Override // kotlinx.coroutines.flow.MutableStateFlow
    public final void setValue(Object obj) {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                mutableStateFlow.setValue(obj);
                break;
            default:
                mutableStateFlow.setValue(obj);
                break;
        }
    }

    @Override // kotlinx.coroutines.flow.MutableSharedFlow
    public final boolean tryEmit(Object obj) {
        int i6 = this.f12851e;
        MutableStateFlow mutableStateFlow = this.f12852h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return mutableStateFlow.tryEmit(obj);
    }

    public p2(int i6, Object obj) {
        this.f12851e = i6;
        if (i6 != 1) {
            this.f12852h = StateFlowKt.MutableStateFlow(obj);
        } else {
            this.f12852h = StateFlowKt.MutableStateFlow(obj);
        }
    }
}
