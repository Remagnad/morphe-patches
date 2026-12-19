package com.honeyspace.gesture.datasource;

import com.honeyspace.gesture.entity.DisplayInfo;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.DisplaySource$info$2", f = "DisplaySource.kt", i = {}, l = {100}, m = "invokeSuspend", n = {}, s = {})
public final class DisplaySource$info$2 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ DisplaySource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplaySource$info$2(DisplaySource displaySource, Continuation<? super DisplaySource$info$2> continuation) {
        super(2, continuation);
        this.this$0 = displaySource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        DisplaySource$info$2 displaySource$info$2 = new DisplaySource$info$2(this.this$0, continuation);
        displaySource$info$2.L$0 = obj;
        return displaySource$info$2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.L$0;
            DisplayInfo displayInfoLoadInfo = this.this$0.loadInfo();
            this.label = 1;
            if (flowCollector.emit(displayInfoLoadInfo, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(FlowCollector<? super DisplayInfo> flowCollector, Continuation<? super n> continuation) {
        return ((DisplaySource$info$2) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
    }
}
