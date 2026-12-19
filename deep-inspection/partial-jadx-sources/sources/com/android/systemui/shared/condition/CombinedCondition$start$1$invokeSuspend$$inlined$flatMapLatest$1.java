package com.android.systemui.shared.condition;

import java.util.Collection;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import nm.o;
import um.f;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.android.systemui.shared.condition.CombinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1", f = "CombinedCondition.kt", i = {}, l = {190}, m = "invokeSuspend", n = {}, s = {})
public final class CombinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1 extends SuspendLambda implements f {
    final /* synthetic */ Map $groupedConditions$inlined;
    private /* synthetic */ Object L$0;
    /* synthetic */ Object L$1;
    int label;
    final /* synthetic */ CombinedCondition this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CombinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1(Continuation continuation, CombinedCondition combinedCondition, Map map) {
        super(3, continuation);
        this.this$0 = combinedCondition;
        this.$groupedConditions$inlined = map;
    }

    @Override // um.f
    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((FlowCollector<? super Boolean>) obj, (Boolean) obj2, (Continuation<? super n>) obj3);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.L$0;
            Boolean bool = (Boolean) this.L$1;
            Flow flowLazilyEvaluate = bool == null ? this.this$0.lazilyEvaluate((Collection) this.$groupedConditions$inlined.getOrDefault(Boxing.boxBoolean(false), o.f18313e), false) : FlowKt.flowOf(bool);
            this.label = 1;
            if (FlowKt.emitAll(flowCollector, flowLazilyEvaluate, this) == coroutine_suspended) {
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

    public final Object invoke(FlowCollector<? super Boolean> flowCollector, Boolean bool, Continuation<? super n> continuation) {
        CombinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1 combinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1 = new CombinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1(continuation, this.this$0, this.$groupedConditions$inlined);
        combinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1.L$0 = flowCollector;
        combinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1.L$1 = bool;
        return combinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1.invokeSuspend(n.f17980a);
    }
}
