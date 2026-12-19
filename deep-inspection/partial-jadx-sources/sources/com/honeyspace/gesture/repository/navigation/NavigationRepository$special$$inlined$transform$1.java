package com.honeyspace.gesture.repository.navigation;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.repository.navigation.NavigationRepository$special$$inlined$transform$1", f = "NavigationRepository.kt", i = {}, l = {40}, m = "invokeSuspend", n = {}, s = {})
public final class NavigationRepository$special$$inlined$transform$1 extends SuspendLambda implements e {
    final /* synthetic */ Flow $this_transform;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.navigation.NavigationRepository$special$$inlined$transform$1$1, reason: invalid class name */
    public static final class AnonymousClass1<T> implements FlowCollector {
        final /* synthetic */ FlowCollector<Boolean> $$this$flow;

        /* JADX INFO: renamed from: com.honeyspace.gesture.repository.navigation.NavigationRepository$special$$inlined$transform$1$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.gesture.repository.navigation.NavigationRepository$special$$inlined$transform$1$1", f = "NavigationRepository.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
        public static final class C00321 extends ContinuationImpl {
            int label;
            /* synthetic */ Object result;

            public C00321(Continuation continuation) {
                super(continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                this.result = obj;
                this.label |= Integer.MIN_VALUE;
                return AnonymousClass1.this.emit(null, this);
            }
        }

        public AnonymousClass1(FlowCollector flowCollector) {
            this.$$this$flow = flowCollector;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlinx.coroutines.flow.FlowCollector
        public final Object emit(T t10, Continuation<? super n> continuation) {
            C00321 c00321;
            if (continuation instanceof C00321) {
                c00321 = (C00321) continuation;
                int i6 = c00321.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    c00321.label = i6 - Integer.MIN_VALUE;
                } else {
                    c00321 = new C00321(continuation);
                }
            } else {
                c00321 = new C00321(continuation);
            }
            Object obj = c00321.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = c00321.label;
            if (i10 == 0) {
                a.l0(obj);
                FlowCollector<Boolean> flowCollector = this.$$this$flow;
                Boolean boolBoxBoolean = Boxing.boxBoolean((((Number) t10).intValue() & 2) != 0);
                c00321.label = 1;
                if (flowCollector.emit(boolBoxBoolean, c00321) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NavigationRepository$special$$inlined$transform$1(Flow flow, Continuation continuation) {
        super(2, continuation);
        this.$this_transform = flow;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        NavigationRepository$special$$inlined$transform$1 navigationRepository$special$$inlined$transform$1 = new NavigationRepository$special$$inlined$transform$1(this.$this_transform, continuation);
        navigationRepository$special$$inlined$transform$1.L$0 = obj;
        return navigationRepository$special$$inlined$transform$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.L$0;
            Flow flow = this.$this_transform;
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(flowCollector);
            this.label = 1;
            if (flow.collect(anonymousClass1, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(FlowCollector<? super Boolean> flowCollector, Continuation<? super n> continuation) {
        return ((NavigationRepository$special$$inlined$transform$1) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
    }
}
