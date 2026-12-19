package com.android.systemui.shared.condition;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import nm.m;
import nm.o;

/* JADX INFO: loaded from: classes.dex */
public final class CombinedCondition extends Condition {
    private final mm.d _startStrategy$delegate;
    private final Collection<Condition> conditions;
    private Job job;
    private final int operand;
    private final CoroutineScope scope;

    /* JADX INFO: renamed from: com.android.systemui.shared.condition.CombinedCondition$lazilyEvaluate$1, reason: invalid class name */
    @DebugMetadata(c = "com.android.systemui.shared.condition.CombinedCondition$lazilyEvaluate$1", f = "CombinedCondition.kt", i = {}, l = {158}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        final /* synthetic */ Collection<Condition> $conditions;
        final /* synthetic */ boolean $filterUnknown;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ CombinedCondition this$0;

        /* JADX INFO: renamed from: com.android.systemui.shared.condition.CombinedCondition$lazilyEvaluate$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C00051 extends k implements um.a {
            final /* synthetic */ Collection<Condition> $conditions;
            final /* synthetic */ List<Job> $jobs;
            final /* synthetic */ List<Boolean> $values;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            public C00051(List<Job> list, Collection<? extends Condition> collection, List<Boolean> list2) {
                super(0);
                this.$jobs = list;
                this.$conditions = collection;
                this.$values = list2;
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public /* bridge */ /* synthetic */ Object mo181invoke() {
                m54invoke();
                return n.f17980a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m54invoke() {
                AnonymousClass1.invokeSuspend$cancelAllExcept(this.$jobs, this.$conditions, this.$values, -1);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass1(Collection<? extends Condition> collection, boolean z2, CombinedCondition combinedCondition, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$conditions = collection;
            this.$filterUnknown = z2;
            this.this$0 = combinedCondition;
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Code duplicated, block: B:31:0x0074  */
        /* JADX WARN: Code duplicated, block: B:33:0x007d  */
        public static final void invokeSuspend$cancelAllExcept(List<Job> list, Collection<? extends Condition> collection, List<Boolean> list2, int i6) {
            Job job;
            Object objInvoke;
            int size = list.size();
            int i10 = 0;
            while (i10 < size) {
                if (i10 != i6) {
                    if (i6 != -1) {
                        gi.k.m(collection, "<this>");
                        boolean z2 = collection instanceof List;
                        if (!z2) {
                            f3.c cVar = new f3.c(i10, 6);
                            if (!z2) {
                                if (i10 >= 0) {
                                    Iterator<T> it = collection.iterator();
                                    int i11 = 0;
                                    while (true) {
                                        if (!it.hasNext()) {
                                            objInvoke = cVar.invoke(Integer.valueOf(i10));
                                            break;
                                        }
                                        Object next = it.next();
                                        int i12 = i11 + 1;
                                        if (i10 == i11) {
                                            objInvoke = next;
                                            break;
                                        }
                                        i11 = i12;
                                    }
                                } else {
                                    objInvoke = cVar.invoke(Integer.valueOf(i10));
                                }
                            } else {
                                List list3 = (List) collection;
                                objInvoke = (i10 < 0 || i10 > uh.a.F(list3)) ? cVar.invoke(Integer.valueOf(i10)) : list3.get(i10);
                            }
                        } else {
                            objInvoke = ((List) collection).get(i10);
                        }
                        if (((Condition) objInvoke).getStartStrategy() == 2) {
                            job = list.get(i10);
                            if (job != null) {
                                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                            }
                            list.set(i10, null);
                            list2.set(i10, null);
                        }
                    } else {
                        job = list.get(i10);
                        if (job != null) {
                            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                        }
                        list.set(i10, null);
                        list2.set(i10, null);
                    }
                }
                i10++;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$collectFlow(List<? extends Flow<Boolean>> list, boolean z2, List<Boolean> list2, ProducerScope<? super Boolean> producerScope, CombinedCondition combinedCondition, List<Job> list3, Collection<? extends Condition> collection, int i6) {
            if (list.isEmpty() || i6 == -1) {
                producerScope.mo204trySendJP2dKIU(Evaluator.INSTANCE.evaluate$frameworks__base__packages__SystemUI__shared__android_common__SystemUISharedLib(z2 ? m.G0(list2) : list2, combinedCondition.operand));
            } else {
                list3.set(i6, BuildersKt__Builders_commonKt.launch$default(combinedCondition.scope, null, null, new CombinedCondition$lazilyEvaluate$1$collectFlow$1(list, i6, list2, combinedCondition, producerScope, list3, collection, z2, null), 3, null));
            }
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$conditions, this.$filterUnknown, this.this$0, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                ProducerScope producerScope = (ProducerScope) this.L$0;
                int size = this.$conditions.size();
                ArrayList arrayList = new ArrayList(size);
                boolean z2 = false;
                for (int i10 = 0; i10 < size; i10++) {
                    arrayList.add(null);
                }
                int size2 = this.$conditions.size();
                ArrayList arrayList2 = new ArrayList(size2);
                for (int i11 = 0; i11 < size2; i11++) {
                    arrayList2.add(null);
                }
                Collection<Condition> collection = this.$conditions;
                ArrayList arrayList3 = new ArrayList(cn.n.u0(collection, 10));
                Iterator<T> it = collection.iterator();
                while (it.hasNext()) {
                    arrayList3.add(ConditionExtensionsKt.toFlow((Condition) it.next()));
                }
                Iterator<Condition> it2 = this.$conditions.iterator();
                int i12 = 0;
                while (it2.hasNext()) {
                    int i13 = i12 + 1;
                    if (it2.next().getStartStrategy() == 0) {
                        invokeSuspend$collectFlow(arrayList3, this.$filterUnknown, arrayList2, producerScope, this.this$0, arrayList, this.$conditions, i12);
                        z2 = true;
                    }
                    i12 = i13;
                }
                if (!z2) {
                    invokeSuspend$collectFlow(arrayList3, this.$filterUnknown, arrayList2, producerScope, this.this$0, arrayList, this.$conditions, 0);
                }
                C00051 c00051 = new C00051(arrayList, this.$conditions, arrayList2);
                this.label = 1;
                if (ProduceKt.awaitClose(producerScope, c00051, this) == coroutine_suspended) {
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
        public final Object invoke(ProducerScope<? super Boolean> producerScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.shared.condition.CombinedCondition$start$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.android.systemui.shared.condition.CombinedCondition$start$1", f = "CombinedCondition.kt", i = {}, l = {71}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01181 extends SuspendLambda implements um.e {
        int label;

        public C01181(Continuation<? super C01181> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return CombinedCondition.this.new C01181(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                Collection collection = CombinedCondition.this.conditions;
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (Object obj2 : collection) {
                    Boolean boolBoxBoolean = Boxing.boxBoolean(((Condition) obj2).isOverridingCondition());
                    Object arrayList = linkedHashMap.get(boolBoxBoolean);
                    if (arrayList == null) {
                        arrayList = new ArrayList();
                        linkedHashMap.put(boolBoxBoolean, arrayList);
                    }
                    ((List) arrayList).add(obj2);
                }
                Flow flowTransformLatest = FlowKt.transformLatest(FlowKt.distinctUntilChanged(CombinedCondition.this.lazilyEvaluate((Collection) linkedHashMap.getOrDefault(Boxing.boxBoolean(true), o.f18313e), true)), new CombinedCondition$start$1$invokeSuspend$$inlined$flatMapLatest$1(null, CombinedCondition.this, linkedHashMap));
                final CombinedCondition combinedCondition = CombinedCondition.this;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.android.systemui.shared.condition.CombinedCondition.start.1.2
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj3, Continuation continuation) {
                        return emit((Boolean) obj3, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(Boolean bool, Continuation<? super n> continuation) {
                        if (bool == null) {
                            combinedCondition.clearCondition();
                        } else {
                            combinedCondition.updateCondition(bool.booleanValue());
                        }
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (flowTransformLatest.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((C01181) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public CombinedCondition(CoroutineScope coroutineScope, Collection<? extends Condition> collection, int i6) {
        super(coroutineScope, null, false);
        gi.k.m(coroutineScope, "scope");
        gi.k.m(collection, "conditions");
        this.scope = coroutineScope;
        this.conditions = collection;
        this.operand = i6;
        this._startStrategy$delegate = gi.k.G(new CombinedCondition$_startStrategy$2(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int calculateStartStrategy() {
        Iterator<Condition> it = this.conditions.iterator();
        int i6 = 2;
        while (it.hasNext()) {
            int startStrategy = it.next().getStartStrategy();
            if (startStrategy == 0) {
                return 0;
            }
            if (startStrategy == 1) {
                i6 = 1;
            }
        }
        return i6;
    }

    private final int get_startStrategy() {
        return ((Number) this._startStrategy$delegate.getValue()).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Flow<Boolean> lazilyEvaluate(Collection<? extends Condition> collection, boolean z2) {
        return FlowKt.callbackFlow(new AnonymousClass1(collection, z2, this, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean shouldEarlyReturn(Boolean bool) {
        int i6 = this.operand;
        if (i6 == 0) {
            return gi.k.d(bool, Boolean.FALSE);
        }
        if (i6 != 1) {
            return false;
        }
        return gi.k.d(bool, Boolean.TRUE);
    }

    @Override // com.android.systemui.shared.condition.Condition
    public int getStartStrategy() {
        return get_startStrategy();
    }

    @Override // com.android.systemui.shared.condition.Condition
    public void start() {
        this.job = BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C01181(null), 3, null);
    }

    @Override // com.android.systemui.shared.condition.Condition
    public void stop() {
        Job job = this.job;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.job = null;
    }
}
