package com.android.systemui.shared.condition;

import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.android.systemui.shared.condition.CombinedCondition$lazilyEvaluate$1$collectFlow$1", f = "CombinedCondition.kt", i = {}, l = {131}, m = "invokeSuspend", n = {}, s = {})
public final class CombinedCondition$lazilyEvaluate$1$collectFlow$1 extends SuspendLambda implements um.e {
    final /* synthetic */ ProducerScope<Boolean> $$this$callbackFlow;
    final /* synthetic */ Collection<Condition> $conditions;
    final /* synthetic */ boolean $filterUnknown;
    final /* synthetic */ List<Flow<Boolean>> $flows;
    final /* synthetic */ int $index;
    final /* synthetic */ List<Job> $jobs;
    final /* synthetic */ List<Boolean> $values;
    int label;
    final /* synthetic */ CombinedCondition this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public CombinedCondition$lazilyEvaluate$1$collectFlow$1(List<? extends Flow<Boolean>> list, int i6, List<Boolean> list2, CombinedCondition combinedCondition, ProducerScope<? super Boolean> producerScope, List<Job> list3, Collection<? extends Condition> collection, boolean z2, Continuation<? super CombinedCondition$lazilyEvaluate$1$collectFlow$1> continuation) {
        super(2, continuation);
        this.$flows = list;
        this.$index = i6;
        this.$values = list2;
        this.this$0 = combinedCondition;
        this.$$this$callbackFlow = producerScope;
        this.$jobs = list3;
        this.$conditions = collection;
        this.$filterUnknown = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new CombinedCondition$lazilyEvaluate$1$collectFlow$1(this.$flows, this.$index, this.$values, this.this$0, this.$$this$callbackFlow, this.$jobs, this.$conditions, this.$filterUnknown, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            Flow<Boolean> flow = this.$flows.get(this.$index);
            final List<Boolean> list = this.$values;
            final int i10 = this.$index;
            final CombinedCondition combinedCondition = this.this$0;
            final ProducerScope<Boolean> producerScope = this.$$this$callbackFlow;
            final List<Job> list2 = this.$jobs;
            final Collection<Condition> collection = this.$conditions;
            final List<Flow<Boolean>> list3 = this.$flows;
            final boolean z2 = this.$filterUnknown;
            FlowCollector<? super Boolean> flowCollector = new FlowCollector() { // from class: com.android.systemui.shared.condition.CombinedCondition$lazilyEvaluate$1$collectFlow$1.1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                    return emit((Boolean) obj2, (Continuation<? super n>) continuation);
                }

                public final Object emit(Boolean bool, Continuation<? super n> continuation) {
                    int i11;
                    list.set(i10, bool);
                    if (combinedCondition.shouldEarlyReturn(bool)) {
                        producerScope.mo204trySendJP2dKIU(bool);
                        CombinedCondition.AnonymousClass1.invokeSuspend$cancelAllExcept(list2, collection, list, i10);
                    } else {
                        List<Flow<Boolean>> list4 = list3;
                        boolean z3 = z2;
                        List<Boolean> list5 = list;
                        ProducerScope<Boolean> producerScope2 = producerScope;
                        CombinedCondition combinedCondition2 = combinedCondition;
                        List<Job> list6 = list2;
                        Collection<Condition> collection2 = collection;
                        Iterator<Job> it = list6.iterator();
                        int i12 = 0;
                        while (true) {
                            if (!it.hasNext()) {
                                i11 = -1;
                                break;
                            }
                            if (it.next() == null) {
                                i11 = i12;
                                break;
                            }
                            i12++;
                        }
                        CombinedCondition.AnonymousClass1.invokeSuspend$collectFlow(list4, z3, list5, producerScope2, combinedCondition2, list6, collection2, i11);
                    }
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
        return ((CombinedCondition$lazilyEvaluate$1$collectFlow$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
