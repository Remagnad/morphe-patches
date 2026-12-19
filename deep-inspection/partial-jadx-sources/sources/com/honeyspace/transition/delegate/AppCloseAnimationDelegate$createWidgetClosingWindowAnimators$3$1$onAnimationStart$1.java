package com.honeyspace.transition.delegate;

import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.transition.anim.RectFSpringAnim;
import com.honeyspace.transition.floating.FloatingWidgetView;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1", f = "AppCloseAnimationDelegate.kt", i = {}, l = {539}, m = "invokeSuspend", n = {}, s = {})
public final class AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1 extends SuspendLambda implements e {
    final /* synthetic */ RectFSpringAnim $_spring;
    final /* synthetic */ FloatingWidgetView $fwv;
    final /* synthetic */ Matrix $homeToWindowMatrix;
    final /* synthetic */ RectF $targetRect;
    int label;
    final /* synthetic */ AppCloseAnimationDelegate this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1(FloatingWidgetView floatingWidgetView, Matrix matrix, RectF rectF, AppCloseAnimationDelegate appCloseAnimationDelegate, RectFSpringAnim rectFSpringAnim, Continuation<? super AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1> continuation) {
        super(2, continuation);
        this.$fwv = floatingWidgetView;
        this.$homeToWindowMatrix = matrix;
        this.$targetRect = rectF;
        this.this$0 = appCloseAnimationDelegate;
        this.$_spring = rectFSpringAnim;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1(this.$fwv, this.$homeToWindowMatrix, this.$targetRect, this.this$0, this.$_spring, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            final StateFlow<RectF> finalPosition = this.$fwv.getFinalPosition();
            final Flow flow = FlowKt.flow(new AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$transform$1(new Flow<RectF>() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$1

                /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ FlowCollector $this_unsafeFlow;

                    /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$1$2$1, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$1$2", f = "AppCloseAnimationDelegate.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                    public static final class AnonymousClass1 extends ContinuationImpl {
                        Object L$0;
                        Object L$1;
                        int label;
                        /* synthetic */ Object result;

                        public AnonymousClass1(Continuation continuation) {
                            super(continuation);
                        }

                        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(FlowCollector flowCollector) {
                        this.$this_unsafeFlow = flowCollector;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public final Object emit(Object obj, Continuation continuation) {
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
                        Object obj2 = anonymousClass1.result;
                        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        int i10 = anonymousClass1.label;
                        if (i10 == 0) {
                            uh.a.l0(obj2);
                            FlowCollector flowCollector = this.$this_unsafeFlow;
                            if (!((RectF) obj).isEmpty()) {
                                anonymousClass1.label = 1;
                                if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                        } else {
                            if (i10 != 1) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            uh.a.l0(obj2);
                        }
                        return n.f17980a;
                    }
                }

                @Override // kotlinx.coroutines.flow.Flow
                public Object collect(FlowCollector<? super RectF> flowCollector, Continuation continuation) {
                    Object objCollect = finalPosition.collect(new AnonymousClass2(flowCollector), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            }, null, this.$homeToWindowMatrix));
            final RectF rectF = this.$targetRect;
            Flow<RectF> flow2 = new Flow<RectF>() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$2

                /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$2$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ RectF $targetRect$inlined;
                    final /* synthetic */ FlowCollector $this_unsafeFlow;

                    /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$2$2$1, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1$invokeSuspend$$inlined$filter$2$2", f = "AppCloseAnimationDelegate.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                    public static final class AnonymousClass1 extends ContinuationImpl {
                        Object L$0;
                        Object L$1;
                        int label;
                        /* synthetic */ Object result;

                        public AnonymousClass1(Continuation continuation) {
                            super(continuation);
                        }

                        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(FlowCollector flowCollector, RectF rectF) {
                        this.$this_unsafeFlow = flowCollector;
                        this.$targetRect$inlined = rectF;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public final Object emit(Object obj, Continuation continuation) {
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
                        Object obj2 = anonymousClass1.result;
                        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        int i10 = anonymousClass1.label;
                        if (i10 == 0) {
                            uh.a.l0(obj2);
                            FlowCollector flowCollector = this.$this_unsafeFlow;
                            if (!k.d((RectF) obj, this.$targetRect$inlined)) {
                                anonymousClass1.label = 1;
                                if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                        } else {
                            if (i10 != 1) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            uh.a.l0(obj2);
                        }
                        return n.f17980a;
                    }
                }

                @Override // kotlinx.coroutines.flow.Flow
                public Object collect(FlowCollector<? super RectF> flowCollector, Continuation continuation) {
                    Object objCollect = flow.collect(new AnonymousClass2(flowCollector, rectF), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            };
            final AppCloseAnimationDelegate appCloseAnimationDelegate = this.this$0;
            final RectFSpringAnim rectFSpringAnim = this.$_spring;
            FlowCollector<? super RectF> flowCollector = new FlowCollector() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1.4
                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                    return emit((RectF) obj2, (Continuation<? super n>) continuation);
                }

                public final Object emit(RectF rectF2, Continuation<? super n> continuation) {
                    LogTagBuildersKt.info(appCloseAnimationDelegate, "fiv.finalPosition " + rectF2);
                    RectFSpringAnim rectFSpringAnim2 = rectFSpringAnim;
                    Rect rect = new Rect();
                    rectF2.roundOut(rect);
                    rectFSpringAnim2.animateToFinalPosition(rect);
                    return n.f17980a;
                }
            };
            this.label = 1;
            if (flow2.collect(flowCollector, this) == coroutine_suspended) {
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
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
