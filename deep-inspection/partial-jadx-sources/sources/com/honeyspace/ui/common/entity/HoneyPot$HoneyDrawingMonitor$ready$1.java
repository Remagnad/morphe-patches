package com.honeyspace.ui.common.entity;

import androidx.fragment.app.y;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneyPot$HoneyDrawingMonitor$ready$1", f = "HoneyPot.kt", i = {}, l = {HttpStatusCodes.STATUS_CODE_NOT_FOUND}, m = "invokeSuspend", n = {}, s = {})
public final class HoneyPot$HoneyDrawingMonitor$ready$1 extends SuspendLambda implements e {
    int label;
    final /* synthetic */ HoneyPot.HoneyDrawingMonitor this$0;
    final /* synthetic */ HoneyPot this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyPot$HoneyDrawingMonitor$ready$1(HoneyPot.HoneyDrawingMonitor honeyDrawingMonitor, HoneyPot honeyPot, Continuation<? super HoneyPot$HoneyDrawingMonitor$ready$1> continuation) {
        super(2, continuation);
        this.this$0 = honeyDrawingMonitor;
        this.this$1 = honeyPot;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new HoneyPot$HoneyDrawingMonitor$ready$1(this.this$0, this.this$1, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            a.l0(obj);
            List drawingFinishedStateList = this.this$0.getDrawingFinishedStateList();
            if (drawingFinishedStateList.isEmpty()) {
                LogTagBuildersKt.info(this.this$1, "HoneyDrawingMonitor.ready():child is empty ");
                this.this$0.finishSelfDrawing();
            } else {
                final HoneyPot.HoneyDrawingMonitor honeyDrawingMonitor = this.this$0;
                Iterator it = drawingFinishedStateList.iterator();
                if (it.hasNext()) {
                    StateFlow stateFlow = (StateFlow) it.next();
                    FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.ui.common.entity.HoneyPot$HoneyDrawingMonitor$ready$1$1$1
                        @Override // kotlinx.coroutines.flow.FlowCollector
                        public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                            return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                        }

                        public final Object emit(boolean z2, Continuation<? super n> continuation) {
                            honeyDrawingMonitor.finishSelfDrawing();
                            return n.f17980a;
                        }
                    };
                    this.label = 1;
                    if (stateFlow.collect(flowCollector, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            return n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        throw new y();
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((HoneyPot$HoneyDrawingMonitor$ready$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
