package com.android.systemui.shared.condition;

import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class ConditionExtensionsKt {

    /* JADX INFO: renamed from: com.android.systemui.shared.condition.ConditionExtensionsKt$toFlow$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.android.systemui.shared.condition.ConditionExtensionsKt$toFlow$1", f = "ConditionExtensions.kt", i = {}, l = {48}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01191 extends SuspendLambda implements um.e {
        final /* synthetic */ Condition $this_toFlow;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.android.systemui.shared.condition.ConditionExtensionsKt$toFlow$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C00061 extends k implements um.a {
            final /* synthetic */ Condition.Callback $callback;
            final /* synthetic */ Condition $this_toFlow;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00061(Condition condition, Condition.Callback callback) {
                super(0);
                this.$this_toFlow = condition;
                this.$callback = callback;
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public /* bridge */ /* synthetic */ Object mo181invoke() {
                m55invoke();
                return n.f17980a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m55invoke() {
                this.$this_toFlow.removeCallback(this.$callback);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01191(Condition condition, Continuation<? super C01191> continuation) {
            super(2, continuation);
            this.$this_toFlow = condition;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C01191 c01191 = new C01191(this.$this_toFlow, continuation);
            c01191.L$0 = obj;
            return c01191;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final ProducerScope producerScope = (ProducerScope) this.L$0;
                Condition.Callback callback = new Condition.Callback() { // from class: com.android.systemui.shared.condition.ConditionExtensionsKt$toFlow$1$callback$1
                    @Override // com.android.systemui.shared.condition.Condition.Callback
                    public final void onConditionChanged(Condition condition) {
                        if (condition.isConditionSet()) {
                            producerScope.mo204trySendJP2dKIU(Boolean.valueOf(condition.isConditionMet()));
                        } else {
                            producerScope.mo204trySendJP2dKIU(null);
                        }
                    }
                };
                this.$this_toFlow.addCallback(callback);
                callback.onConditionChanged(this.$this_toFlow);
                C00061 c00061 = new C00061(this.$this_toFlow, callback);
                this.label = 1;
                if (ProduceKt.awaitClose(producerScope, c00061, this) == coroutine_suspended) {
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
            return ((C01191) create(producerScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final Condition toCondition(Flow<Boolean> flow, CoroutineScope coroutineScope, int i6) {
        gi.k.m(flow, "<this>");
        gi.k.m(coroutineScope, "scope");
        return toCondition$default(flow, coroutineScope, i6, null, 4, null);
    }

    public static /* synthetic */ Condition toCondition$default(Flow flow, CoroutineScope coroutineScope, int i6, Boolean bool, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            bool = null;
        }
        return toCondition(flow, coroutineScope, i6, bool);
    }

    public static final Flow<Boolean> toFlow(Condition condition) {
        gi.k.m(condition, "<this>");
        return FlowKt.distinctUntilChanged(FlowKt.callbackFlow(new C01191(condition, null)));
    }

    public static final Condition toCondition(Flow<Boolean> flow, CoroutineScope coroutineScope, int i6, Boolean bool) {
        gi.k.m(flow, "<this>");
        gi.k.m(coroutineScope, "scope");
        return new Condition(bool, flow, i6) { // from class: com.android.systemui.shared.condition.ConditionExtensionsKt.toCondition.1
            final /* synthetic */ int $strategy;
            final /* synthetic */ Flow<Boolean> $this_toCondition;
            private Job job;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(this.$scope, bool, false);
                this.$this_toCondition = flow;
                this.$strategy = i6;
            }

            public final Job getJob() {
                return this.job;
            }

            @Override // com.android.systemui.shared.condition.Condition
            public int getStartStrategy() {
                return this.$strategy;
            }

            public final void setJob(Job job) {
                this.job = job;
            }

            @Override // com.android.systemui.shared.condition.Condition
            public void start() {
                this.job = BuildersKt__Builders_commonKt.launch$default(this.$scope, null, null, new ConditionExtensionsKt$toCondition$1$start$1(this.$this_toCondition, this, null), 3, null);
            }

            @Override // com.android.systemui.shared.condition.Condition
            public void stop() {
                Job job = this.job;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                this.job = null;
            }
        };
    }
}
