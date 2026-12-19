package com.honeyspace.transition.delegate;

import android.graphics.Matrix;
import android.graphics.RectF;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1", f = "AppCloseAnimationDelegate.kt", i = {}, l = {40}, m = "invokeSuspend", n = {}, s = {})
public final class AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1 extends SuspendLambda implements e {
    final /* synthetic */ Matrix $homeToWindowMatrix$inlined;
    final /* synthetic */ Flow $this_transform;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1$1, reason: invalid class name */
    public static final class AnonymousClass1<T> implements FlowCollector {
        final /* synthetic */ FlowCollector<RectF> $$this$flow;
        final /* synthetic */ Matrix $homeToWindowMatrix$inlined;

        /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1$1", f = "AppCloseAnimationDelegate.kt", i = {}, l = {225}, m = "emit", n = {}, s = {})
        public static final class C00521 extends ContinuationImpl {
            int label;
            /* synthetic */ Object result;

            public C00521(Continuation continuation) {
                super(continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                this.result = obj;
                this.label |= Integer.MIN_VALUE;
                return AnonymousClass1.this.emit(null, this);
            }
        }

        public AnonymousClass1(FlowCollector flowCollector, Matrix matrix) {
            this.$homeToWindowMatrix$inlined = matrix;
            this.$$this$flow = flowCollector;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlinx.coroutines.flow.FlowCollector
        public final Object emit(T t10, Continuation<? super n> continuation) {
            C00521 c00521;
            if (continuation instanceof C00521) {
                c00521 = (C00521) continuation;
                int i6 = c00521.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    c00521.label = i6 - Integer.MIN_VALUE;
                } else {
                    c00521 = new C00521(continuation);
                }
            } else {
                c00521 = new C00521(continuation);
            }
            Object obj = c00521.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = c00521.label;
            if (i10 == 0) {
                uh.a.l0(obj);
                FlowCollector<RectF> flowCollector = this.$$this$flow;
                RectF rectF = new RectF((RectF) t10);
                this.$homeToWindowMatrix$inlined.mapRect(rectF);
                c00521.label = 1;
                if (flowCollector.emit(rectF, c00521) == coroutine_suspended) {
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
    public AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1(Flow flow, Continuation continuation, Matrix matrix) {
        super(2, continuation);
        this.$this_transform = flow;
        this.$homeToWindowMatrix$inlined = matrix;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1 appCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1 = new AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1(this.$this_transform, continuation, this.$homeToWindowMatrix$inlined);
        appCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1.L$0 = obj;
        return appCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.L$0;
            Flow flow = this.$this_transform;
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(flowCollector, this.$homeToWindowMatrix$inlined);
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
    public final Object invoke(FlowCollector<? super RectF> flowCollector, Continuation<? super n> continuation) {
        return ((AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
    }
}
