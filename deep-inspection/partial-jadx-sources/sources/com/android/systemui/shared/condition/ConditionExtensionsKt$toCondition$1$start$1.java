package com.android.systemui.shared.condition;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.android.systemui.shared.condition.ConditionExtensionsKt$toCondition$1$start$1", f = "ConditionExtensions.kt", i = {}, l = {23}, m = "invokeSuspend", n = {}, s = {})
public final class ConditionExtensionsKt$toCondition$1$start$1 extends SuspendLambda implements um.e {
    final /* synthetic */ Flow<Boolean> $this_toCondition;
    int label;
    final /* synthetic */ ConditionExtensionsKt.AnonymousClass1 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ConditionExtensionsKt$toCondition$1$start$1(Flow<Boolean> flow, ConditionExtensionsKt.AnonymousClass1 anonymousClass1, Continuation<? super ConditionExtensionsKt$toCondition$1$start$1> continuation) {
        super(2, continuation);
        this.$this_toCondition = flow;
        this.this$0 = anonymousClass1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ConditionExtensionsKt$toCondition$1$start$1(this.$this_toCondition, this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            Flow<Boolean> flow = this.$this_toCondition;
            final ConditionExtensionsKt.AnonymousClass1 anonymousClass1 = this.this$0;
            FlowCollector<? super Boolean> flowCollector = new FlowCollector() { // from class: com.android.systemui.shared.condition.ConditionExtensionsKt$toCondition$1$start$1.1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                    return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                }

                public final Object emit(boolean z2, Continuation<? super n> continuation) {
                    anonymousClass1.updateCondition(z2);
                    return n.f17980a;
                }
            };
            this.label = 1;
            if (flow.collect(flowCollector, this) == coroutine_suspended) {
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
        return ((ConditionExtensionsKt$toCondition$1$start$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
