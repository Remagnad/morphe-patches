package com.honeyspace.gesture.presentation;

import com.honeyspace.common.utils.ViewExtensionKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.presentation.GestureTaskListView$1$invokeSuspend$$inlined$transform$1", f = "GestureTaskListView.kt", i = {}, l = {40}, m = "invokeSuspend", n = {}, s = {})
public final class GestureTaskListView$1$invokeSuspend$$inlined$transform$1 extends SuspendLambda implements um.e {
    final /* synthetic */ Flow $this_transform;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ GestureTaskListView this$0;

    /* JADX INFO: renamed from: com.honeyspace.gesture.presentation.GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1, reason: invalid class name */
    public static final class AnonymousClass1<T> implements FlowCollector {
        final /* synthetic */ FlowCollector<GestureTaskListView.AnonymousClass1.State> $$this$flow;
        final /* synthetic */ GestureTaskListView this$0;

        /* JADX INFO: renamed from: com.honeyspace.gesture.presentation.GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.gesture.presentation.GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1", f = "GestureTaskListView.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
        public static final class C00221 extends ContinuationImpl {
            int label;
            /* synthetic */ Object result;

            public C00221(Continuation continuation) {
                super(continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                this.result = obj;
                this.label |= Integer.MIN_VALUE;
                return AnonymousClass1.this.emit(null, this);
            }
        }

        public AnonymousClass1(FlowCollector flowCollector, GestureTaskListView gestureTaskListView) {
            this.this$0 = gestureTaskListView;
            this.$$this$flow = flowCollector;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlinx.coroutines.flow.FlowCollector
        public final Object emit(T t10, Continuation<? super n> continuation) {
            C00221 c00221;
            if (continuation instanceof C00221) {
                c00221 = (C00221) continuation;
                int i6 = c00221.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    c00221.label = i6 - Integer.MIN_VALUE;
                } else {
                    c00221 = new C00221(continuation);
                }
            } else {
                c00221 = new C00221(continuation);
            }
            Object obj = c00221.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = c00221.label;
            if (i10 == 0) {
                uh.a.l0(obj);
                FlowCollector<GestureTaskListView.AnonymousClass1.State> flowCollector = this.$$this$flow;
                GestureTaskListView.AnonymousClass1.State state = new GestureTaskListView.AnonymousClass1.State(((Number) t10).intValue() != 0, ViewExtensionKt.getScale(this.this$0) > 0.96f || this.this$0.isHomeQuickSwitch, this.this$0.isTouchMoving);
                c00221.label = 1;
                if (flowCollector.emit(state, c00221) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskListView$1$invokeSuspend$$inlined$transform$1(Flow flow, Continuation continuation, GestureTaskListView gestureTaskListView) {
        super(2, continuation);
        this.$this_transform = flow;
        this.this$0 = gestureTaskListView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        GestureTaskListView$1$invokeSuspend$$inlined$transform$1 gestureTaskListView$1$invokeSuspend$$inlined$transform$1 = new GestureTaskListView$1$invokeSuspend$$inlined$transform$1(this.$this_transform, continuation, this.this$0);
        gestureTaskListView$1$invokeSuspend$$inlined$transform$1.L$0 = obj;
        return gestureTaskListView$1$invokeSuspend$$inlined$transform$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.L$0;
            Flow flow = this.$this_transform;
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(flowCollector, this.this$0);
            this.label = 1;
            if (flow.collect(anonymousClass1, this) == coroutine_suspended) {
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
    public final Object invoke(FlowCollector<? super GestureTaskListView.AnonymousClass1.State> flowCollector, Continuation<? super n> continuation) {
        return ((GestureTaskListView$1$invokeSuspend$$inlined$transform$1) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
    }
}
