package kotlinx.coroutines.flow;

import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.flow.internal.AbortFlowException;
import kotlinx.coroutines.flow.internal.FlowExceptions_commonKt;
import kotlinx.coroutines.flow.internal.NullSurrogateKt;
import kotlinx.coroutines.internal.Symbol;
import mm.n;
import uh.a;
import um.e;
import um.f;

/* JADX INFO: loaded from: classes2.dex */
final /* synthetic */ class FlowKt__ReduceKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$first$1, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0, 0}, l = {183}, m = "first", n = {"result", "collector$iv"}, s = {"L$0", "L$1"})
    public static final class AnonymousClass1<T> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.first(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$first$3, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0, 0, 0}, l = {183}, m = "first", n = {"predicate", "result", "collector$iv"}, s = {"L$0", "L$1", "L$2"})
    public static final class AnonymousClass3<T> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.first(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$firstOrNull$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0, 0}, l = {183}, m = "firstOrNull", n = {"result", "collector$iv"}, s = {"L$0", "L$1"})
    public static final class C03831<T> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C03831(Continuation<? super C03831> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.firstOrNull(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$firstOrNull$3, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0, 0}, l = {183}, m = "firstOrNull", n = {"result", "collector$iv"}, s = {"L$0", "L$1"})
    public static final class C03843<T> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C03843(Continuation<? super C03843> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.firstOrNull(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$fold$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0}, l = {44}, m = "fold", n = {"accumulator"}, s = {"L$0"})
    public static final class C03851<T, R> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C03851(Continuation<? super C03851> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt__ReduceKt.fold(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$fold$2, reason: invalid class name */
    public static final class AnonymousClass2<T> implements FlowCollector {
        final /* synthetic */ z $accumulator;
        final /* synthetic */ f $operation;

        public AnonymousClass2(z zVar, f fVar) {
            this.$accumulator = zVar;
            this.$operation = fVar;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        @Override // kotlinx.coroutines.flow.FlowCollector
        public final Object emit(T t10, Continuation<? super n> continuation) {
            FlowKt__ReduceKt$fold$2$emit$1 flowKt__ReduceKt$fold$2$emit$1;
            z zVar;
            if (continuation instanceof FlowKt__ReduceKt$fold$2$emit$1) {
                flowKt__ReduceKt$fold$2$emit$1 = (FlowKt__ReduceKt$fold$2$emit$1) continuation;
                int i6 = flowKt__ReduceKt$fold$2$emit$1.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    flowKt__ReduceKt$fold$2$emit$1.label = i6 - Integer.MIN_VALUE;
                } else {
                    flowKt__ReduceKt$fold$2$emit$1 = new FlowKt__ReduceKt$fold$2$emit$1(this, continuation);
                }
            } else {
                flowKt__ReduceKt$fold$2$emit$1 = new FlowKt__ReduceKt$fold$2$emit$1(this, continuation);
            }
            Object obj = flowKt__ReduceKt$fold$2$emit$1.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = flowKt__ReduceKt$fold$2$emit$1.label;
            if (i10 == 0) {
                a.l0(obj);
                z zVar2 = this.$accumulator;
                f fVar = this.$operation;
                Object obj2 = zVar2.f16619e;
                flowKt__ReduceKt$fold$2$emit$1.L$0 = zVar2;
                flowKt__ReduceKt$fold$2$emit$1.label = 1;
                Object objInvoke = fVar.invoke(obj2, t10, flowKt__ReduceKt$fold$2$emit$1);
                if (objInvoke == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = objInvoke;
                zVar = zVar2;
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                zVar = (z) flowKt__ReduceKt$fold$2$emit$1.L$0;
                a.l0(obj);
            }
            zVar.f16619e = obj;
            return n.f17980a;
        }

        public final Object emit$$forInline(T t10, Continuation<? super n> continuation) {
            new FlowKt__ReduceKt$fold$2$emit$1(this, continuation);
            z zVar = this.$accumulator;
            zVar.f16619e = this.$operation.invoke(zVar.f16619e, t10, continuation);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$last$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0}, l = {155}, m = "last", n = {"result"}, s = {"L$0"})
    public static final class C03861<T> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C03861(Continuation<? super C03861> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.last(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$lastOrNull$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0}, l = {167}, m = "lastOrNull", n = {"result"}, s = {"L$0"})
    public static final class C03881<T> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C03881(Continuation<? super C03881> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.lastOrNull(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$reduce$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0}, l = {22}, m = "reduce", n = {"accumulator"}, s = {"L$0"})
    public static final class C03901<S, T extends S> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C03901(Continuation<? super C03901> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.reduce(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$reduce$2, reason: invalid class name and case insensitive filesystem */
    public static final class C03912<T> implements FlowCollector {
        final /* synthetic */ z $accumulator;
        final /* synthetic */ f $operation;

        public C03912(z zVar, f fVar) {
            this.$accumulator = zVar;
            this.$operation = fVar;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        @Override // kotlinx.coroutines.flow.FlowCollector
        public final Object emit(T t10, Continuation<? super n> continuation) {
            FlowKt__ReduceKt$reduce$2$emit$1 flowKt__ReduceKt$reduce$2$emit$1;
            z zVar;
            Object obj;
            z zVar2;
            Object obj2;
            if (continuation instanceof FlowKt__ReduceKt$reduce$2$emit$1) {
                flowKt__ReduceKt$reduce$2$emit$1 = (FlowKt__ReduceKt$reduce$2$emit$1) continuation;
                int i6 = flowKt__ReduceKt$reduce$2$emit$1.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    flowKt__ReduceKt$reduce$2$emit$1.label = i6 - Integer.MIN_VALUE;
                } else {
                    flowKt__ReduceKt$reduce$2$emit$1 = new FlowKt__ReduceKt$reduce$2$emit$1(this, continuation);
                }
            } else {
                flowKt__ReduceKt$reduce$2$emit$1 = new FlowKt__ReduceKt$reduce$2$emit$1(this, continuation);
            }
            Object obj3 = flowKt__ReduceKt$reduce$2$emit$1.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = flowKt__ReduceKt$reduce$2$emit$1.label;
            if (i10 == 0) {
                a.l0(obj3);
                zVar = this.$accumulator;
                Object obj4 = zVar.f16619e;
                obj2 = t10;
                if (obj4 != NullSurrogateKt.NULL) {
                    f fVar = this.$operation;
                    flowKt__ReduceKt$reduce$2$emit$1.L$0 = zVar;
                    flowKt__ReduceKt$reduce$2$emit$1.label = 1;
                    Object objInvoke = fVar.invoke(obj4, t10, flowKt__ReduceKt$reduce$2$emit$1);
                    if (objInvoke == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    obj = objInvoke;
                    zVar2 = zVar;
                }
                zVar.f16619e = obj2;
                return n.f17980a;
            }
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar2 = (z) flowKt__ReduceKt$reduce$2$emit$1.L$0;
            a.l0(obj3);
            obj = (T) obj3;
            zVar = zVar2;
            obj2 = obj;
            zVar.f16619e = obj2;
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$single$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0}, l = {57}, m = "single", n = {"result"}, s = {"L$0"})
    public static final class C03921<T> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C03921(Continuation<? super C03921> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.single(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ReduceKt$singleOrNull$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt", f = "Reduce.kt", i = {0, 0}, l = {183}, m = "singleOrNull", n = {"result", "collector$iv"}, s = {"L$0", "L$1"})
    public static final class C03941<T> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C03941(Continuation<? super C03941> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.singleOrNull(null, this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object first(Flow<? extends T> flow, Continuation<? super T> continuation) {
        AnonymousClass1 anonymousClass1;
        z zVar;
        AbortFlowException e3;
        FlowCollector<T> flowCollector;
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        if (i10 == 0) {
            a.l0(obj);
            final z zVar2 = new z();
            zVar2.f16619e = NullSurrogateKt.NULL;
            FlowCollector<T> flowCollector2 = new FlowCollector<T>() { // from class: kotlinx.coroutines.flow.FlowKt__ReduceKt$first$$inlined$collectWhile$1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public Object emit(T t10, Continuation<? super n> continuation2) {
                    zVar2.f16619e = t10;
                    throw new AbortFlowException(this);
                }
            };
            try {
                anonymousClass1.L$0 = zVar2;
                anonymousClass1.L$1 = flowCollector2;
                anonymousClass1.label = 1;
                if (flow.collect(flowCollector2, anonymousClass1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                zVar = zVar2;
            } catch (AbortFlowException e10) {
                zVar = zVar2;
                e3 = e10;
                flowCollector = flowCollector2;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            flowCollector = (FlowKt__ReduceKt$first$$inlined$collectWhile$1) anonymousClass1.L$1;
            zVar = (z) anonymousClass1.L$0;
            try {
                a.l0(obj);
            } catch (AbortFlowException e11) {
                e3 = e11;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        }
        Object obj2 = zVar.f16619e;
        if (obj2 != NullSurrogateKt.NULL) {
            return obj2;
        }
        throw new NoSuchElementException("Expected at least one element");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object firstOrNull(Flow<? extends T> flow, Continuation<? super T> continuation) {
        C03831 c03831;
        z zVar;
        AbortFlowException e3;
        FlowCollector<T> flowCollector;
        if (continuation instanceof C03831) {
            c03831 = (C03831) continuation;
            int i6 = c03831.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03831.label = i6 - Integer.MIN_VALUE;
            } else {
                c03831 = new C03831(continuation);
            }
        } else {
            c03831 = new C03831(continuation);
        }
        Object obj = c03831.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03831.label;
        if (i10 == 0) {
            a.l0(obj);
            final z zVar2 = new z();
            FlowCollector<T> flowCollector2 = new FlowCollector<T>() { // from class: kotlinx.coroutines.flow.FlowKt__ReduceKt$firstOrNull$$inlined$collectWhile$1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public Object emit(T t10, Continuation<? super n> continuation2) {
                    zVar2.f16619e = t10;
                    throw new AbortFlowException(this);
                }
            };
            try {
                c03831.L$0 = zVar2;
                c03831.L$1 = flowCollector2;
                c03831.label = 1;
                if (flow.collect(flowCollector2, c03831) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                zVar = zVar2;
            } catch (AbortFlowException e10) {
                zVar = zVar2;
                e3 = e10;
                flowCollector = flowCollector2;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            flowCollector = (FlowKt__ReduceKt$firstOrNull$$inlined$collectWhile$1) c03831.L$1;
            zVar = (z) c03831.L$0;
            try {
                a.l0(obj);
            } catch (AbortFlowException e11) {
                e3 = e11;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        }
        return zVar.f16619e;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T, R> Object fold(Flow<? extends T> flow, R r10, f fVar, Continuation<? super R> continuation) {
        C03851 c03851;
        z zVar;
        if (continuation instanceof C03851) {
            c03851 = (C03851) continuation;
            int i6 = c03851.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03851.label = i6 - Integer.MIN_VALUE;
            } else {
                c03851 = new C03851(continuation);
            }
        } else {
            c03851 = new C03851(continuation);
        }
        Object obj = c03851.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03851.label;
        if (i10 == 0) {
            a.l0(obj);
            z zVar2 = new z();
            zVar2.f16619e = r10;
            FlowCollector<? super Object> anonymousClass2 = new AnonymousClass2<>(zVar2, fVar);
            c03851.L$0 = zVar2;
            c03851.label = 1;
            if (flow.collect(anonymousClass2, c03851) == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = (z) c03851.L$0;
            a.l0(obj);
        }
        return zVar.f16619e;
    }

    private static final <T, R> Object fold$$forInline(Flow<? extends T> flow, R r10, f fVar, Continuation<? super R> continuation) {
        z zVar = new z();
        zVar.f16619e = r10;
        flow.collect(new AnonymousClass2(zVar, fVar), continuation);
        return zVar.f16619e;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object last(Flow<? extends T> flow, Continuation<? super T> continuation) {
        C03861 c03861;
        z zVar;
        if (continuation instanceof C03861) {
            c03861 = (C03861) continuation;
            int i6 = c03861.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03861.label = i6 - Integer.MIN_VALUE;
            } else {
                c03861 = new C03861(continuation);
            }
        } else {
            c03861 = new C03861(continuation);
        }
        Object obj = c03861.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03861.label;
        if (i10 == 0) {
            a.l0(obj);
            final z zVar2 = new z();
            zVar2.f16619e = NullSurrogateKt.NULL;
            FlowCollector<? super Object> flowCollector = new FlowCollector() { // from class: kotlinx.coroutines.flow.FlowKt__ReduceKt.last.2
                @Override // kotlinx.coroutines.flow.FlowCollector
                public final Object emit(T t10, Continuation<? super n> continuation2) {
                    zVar2.f16619e = t10;
                    return n.f17980a;
                }
            };
            c03861.L$0 = zVar2;
            c03861.label = 1;
            if (flow.collect(flowCollector, c03861) == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = (z) c03861.L$0;
            a.l0(obj);
        }
        Object obj2 = zVar.f16619e;
        if (obj2 != NullSurrogateKt.NULL) {
            return obj2;
        }
        throw new NoSuchElementException("Expected at least one element");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object lastOrNull(Flow<? extends T> flow, Continuation<? super T> continuation) {
        C03881 c03881;
        z zVar;
        if (continuation instanceof C03881) {
            c03881 = (C03881) continuation;
            int i6 = c03881.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03881.label = i6 - Integer.MIN_VALUE;
            } else {
                c03881 = new C03881(continuation);
            }
        } else {
            c03881 = new C03881(continuation);
        }
        Object obj = c03881.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03881.label;
        if (i10 == 0) {
            a.l0(obj);
            final z zVar2 = new z();
            FlowCollector<? super Object> flowCollector = new FlowCollector() { // from class: kotlinx.coroutines.flow.FlowKt__ReduceKt.lastOrNull.2
                @Override // kotlinx.coroutines.flow.FlowCollector
                public final Object emit(T t10, Continuation<? super n> continuation2) {
                    zVar2.f16619e = t10;
                    return n.f17980a;
                }
            };
            c03881.L$0 = zVar2;
            c03881.label = 1;
            if (flow.collect(flowCollector, c03881) == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = (z) c03881.L$0;
            a.l0(obj);
        }
        return zVar.f16619e;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <S, T extends S> Object reduce(Flow<? extends T> flow, f fVar, Continuation<? super S> continuation) {
        C03901 c03901;
        z zVar;
        if (continuation instanceof C03901) {
            c03901 = (C03901) continuation;
            int i6 = c03901.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03901.label = i6 - Integer.MIN_VALUE;
            } else {
                c03901 = new C03901(continuation);
            }
        } else {
            c03901 = new C03901(continuation);
        }
        Object obj = c03901.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03901.label;
        if (i10 == 0) {
            a.l0(obj);
            z zVar2 = new z();
            zVar2.f16619e = NullSurrogateKt.NULL;
            FlowCollector<? super Object> c03912 = new C03912<>(zVar2, fVar);
            c03901.L$0 = zVar2;
            c03901.label = 1;
            if (flow.collect(c03912, c03901) == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = (z) c03901.L$0;
            a.l0(obj);
        }
        Object obj2 = zVar.f16619e;
        if (obj2 != NullSurrogateKt.NULL) {
            return obj2;
        }
        throw new NoSuchElementException("Empty flow can't be reduced");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object single(Flow<? extends T> flow, Continuation<? super T> continuation) {
        C03921 c03921;
        z zVar;
        if (continuation instanceof C03921) {
            c03921 = (C03921) continuation;
            int i6 = c03921.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03921.label = i6 - Integer.MIN_VALUE;
            } else {
                c03921 = new C03921(continuation);
            }
        } else {
            c03921 = new C03921(continuation);
        }
        Object obj = c03921.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03921.label;
        if (i10 == 0) {
            a.l0(obj);
            final z zVar2 = new z();
            zVar2.f16619e = NullSurrogateKt.NULL;
            FlowCollector<? super Object> flowCollector = new FlowCollector() { // from class: kotlinx.coroutines.flow.FlowKt__ReduceKt.single.2
                @Override // kotlinx.coroutines.flow.FlowCollector
                public final Object emit(T t10, Continuation<? super n> continuation2) {
                    z zVar3 = zVar2;
                    if (!(zVar3.f16619e == NullSurrogateKt.NULL)) {
                        throw new IllegalArgumentException("Flow has more than one element".toString());
                    }
                    zVar3.f16619e = t10;
                    return n.f17980a;
                }
            };
            c03921.L$0 = zVar2;
            c03921.label = 1;
            if (flow.collect(flowCollector, c03921) == coroutine_suspended) {
                return coroutine_suspended;
            }
            zVar = zVar2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = (z) c03921.L$0;
            a.l0(obj);
        }
        Object obj2 = zVar.f16619e;
        if (obj2 != NullSurrogateKt.NULL) {
            return obj2;
        }
        throw new NoSuchElementException("Flow is empty");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object singleOrNull(Flow<? extends T> flow, Continuation<? super T> continuation) {
        C03941 c03941;
        z zVar;
        AbortFlowException e3;
        FlowCollector<T> flowCollector;
        if (continuation instanceof C03941) {
            c03941 = (C03941) continuation;
            int i6 = c03941.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03941.label = i6 - Integer.MIN_VALUE;
            } else {
                c03941 = new C03941(continuation);
            }
        } else {
            c03941 = new C03941(continuation);
        }
        Object obj = c03941.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03941.label;
        if (i10 == 0) {
            a.l0(obj);
            final z zVar2 = new z();
            zVar2.f16619e = NullSurrogateKt.NULL;
            FlowCollector<T> flowCollector2 = new FlowCollector<T>() { // from class: kotlinx.coroutines.flow.FlowKt__ReduceKt$singleOrNull$$inlined$collectWhile$1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public Object emit(T t10, Continuation<? super n> continuation2) {
                    boolean z2;
                    z zVar3 = zVar2;
                    Object obj2 = zVar3.f16619e;
                    Symbol symbol = NullSurrogateKt.NULL;
                    if (obj2 == symbol) {
                        zVar3.f16619e = t10;
                        z2 = true;
                    } else {
                        zVar3.f16619e = symbol;
                        z2 = false;
                    }
                    if (z2) {
                        return n.f17980a;
                    }
                    throw new AbortFlowException(this);
                }
            };
            try {
                c03941.L$0 = zVar2;
                c03941.L$1 = flowCollector2;
                c03941.label = 1;
                if (flow.collect(flowCollector2, c03941) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                zVar = zVar2;
            } catch (AbortFlowException e10) {
                zVar = zVar2;
                e3 = e10;
                flowCollector = flowCollector2;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            flowCollector = (FlowKt__ReduceKt$singleOrNull$$inlined$collectWhile$1) c03941.L$1;
            zVar = (z) c03941.L$0;
            try {
                a.l0(obj);
            } catch (AbortFlowException e11) {
                e3 = e11;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        }
        Object obj2 = zVar.f16619e;
        if (obj2 == NullSurrogateKt.NULL) {
            return null;
        }
        return obj2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object first(Flow<? extends T> flow, e eVar, Continuation<? super T> continuation) {
        AnonymousClass3 anonymousClass3;
        e eVar2;
        z zVar;
        AbortFlowException e3;
        FlowCollector<? super Object> flowCollector;
        if (continuation instanceof AnonymousClass3) {
            anonymousClass3 = (AnonymousClass3) continuation;
            int i6 = anonymousClass3.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass3.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass3 = new AnonymousClass3(continuation);
            }
        } else {
            anonymousClass3 = new AnonymousClass3(continuation);
        }
        Object obj = anonymousClass3.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass3.label;
        if (i10 == 0) {
            a.l0(obj);
            z zVar2 = new z();
            zVar2.f16619e = NullSurrogateKt.NULL;
            FlowCollector<? super Object> flowKt__ReduceKt$first$$inlined$collectWhile$2 = new FlowKt__ReduceKt$first$$inlined$collectWhile$2<>(eVar, zVar2);
            try {
                anonymousClass3.L$0 = eVar;
                anonymousClass3.L$1 = zVar2;
                anonymousClass3.L$2 = flowKt__ReduceKt$first$$inlined$collectWhile$2;
                anonymousClass3.label = 1;
                if (flow.collect(flowKt__ReduceKt$first$$inlined$collectWhile$2, anonymousClass3) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                eVar2 = eVar;
                zVar = zVar2;
            } catch (AbortFlowException e10) {
                eVar2 = eVar;
                zVar = zVar2;
                e3 = e10;
                flowCollector = flowKt__ReduceKt$first$$inlined$collectWhile$2;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            flowCollector = (FlowKt__ReduceKt$first$$inlined$collectWhile$2) anonymousClass3.L$2;
            zVar = (z) anonymousClass3.L$1;
            eVar2 = (e) anonymousClass3.L$0;
            try {
                a.l0(obj);
            } catch (AbortFlowException e11) {
                e3 = e11;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        }
        Object obj2 = zVar.f16619e;
        if (obj2 != NullSurrogateKt.NULL) {
            return obj2;
        }
        throw new NoSuchElementException("Expected at least one element matching the predicate " + eVar2);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object firstOrNull(Flow<? extends T> flow, e eVar, Continuation<? super T> continuation) {
        C03843 c03843;
        z zVar;
        AbortFlowException e3;
        FlowCollector<? super Object> flowCollector;
        if (continuation instanceof C03843) {
            c03843 = (C03843) continuation;
            int i6 = c03843.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03843.label = i6 - Integer.MIN_VALUE;
            } else {
                c03843 = new C03843(continuation);
            }
        } else {
            c03843 = new C03843(continuation);
        }
        Object obj = c03843.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03843.label;
        if (i10 == 0) {
            a.l0(obj);
            z zVar2 = new z();
            FlowCollector<? super Object> flowKt__ReduceKt$firstOrNull$$inlined$collectWhile$2 = new FlowKt__ReduceKt$firstOrNull$$inlined$collectWhile$2<>(eVar, zVar2);
            try {
                c03843.L$0 = zVar2;
                c03843.L$1 = flowKt__ReduceKt$firstOrNull$$inlined$collectWhile$2;
                c03843.label = 1;
                if (flow.collect(flowKt__ReduceKt$firstOrNull$$inlined$collectWhile$2, c03843) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                zVar = zVar2;
            } catch (AbortFlowException e10) {
                zVar = zVar2;
                e3 = e10;
                flowCollector = flowKt__ReduceKt$firstOrNull$$inlined$collectWhile$2;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            flowCollector = (FlowKt__ReduceKt$firstOrNull$$inlined$collectWhile$2) c03843.L$1;
            zVar = (z) c03843.L$0;
            try {
                a.l0(obj);
            } catch (AbortFlowException e11) {
                e3 = e11;
                FlowExceptions_commonKt.checkOwnership(e3, flowCollector);
            }
        }
        return zVar.f16619e;
    }
}
