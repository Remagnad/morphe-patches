package com.honeyspace.ui.common.preference;

import com.honeyspace.common.log.LogTagBuildersKt;
import j1.d;
import j1.f;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$default$1", f = "CommonSettingsDataSourceImpl.kt", i = {}, l = {99}, m = "invokeSuspend", n = {}, s = {})
public final class CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1 extends SuspendLambda implements e {
    final /* synthetic */ Object $default;
    final /* synthetic */ d $this_default;
    int label;
    final /* synthetic */ CommonSettingsDataSourceImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1(CommonSettingsDataSourceImpl commonSettingsDataSourceImpl, Object obj, d dVar, Continuation continuation) {
        super(2, continuation);
        this.this$0 = commonSettingsDataSourceImpl;
        this.$default = obj;
        this.$this_default = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1(this.this$0, this.$default, this.$this_default, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            a.l0(obj);
            CommonSettingsDataSourceImpl commonSettingsDataSourceImpl = this.this$0;
            final Flow data = commonSettingsDataSourceImpl.getDataStore(commonSettingsDataSourceImpl.getContext()).getData();
            final CommonSettingsDataSourceImpl commonSettingsDataSourceImpl2 = this.this$0;
            final d dVar = this.$this_default;
            final Object obj2 = this.$default;
            Flow<Object> flow = new Flow<Object>() { // from class: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1.1

                /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ Object $default$inlined;
                    final /* synthetic */ d $this_default$inlined;
                    final /* synthetic */ FlowCollector $this_unsafeFlow;
                    final /* synthetic */ CommonSettingsDataSourceImpl this$0;

                    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1$1$2$1, reason: invalid class name and collision with other inner class name */
                    @DebugMetadata(c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1$1$2", f = "CommonSettingsDataSourceImpl.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                    public static final class C00871 extends ContinuationImpl {
                        Object L$0;
                        int label;
                        /* synthetic */ Object result;

                        public C00871(Continuation continuation) {
                            super(continuation);
                        }

                        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(FlowCollector flowCollector, CommonSettingsDataSourceImpl commonSettingsDataSourceImpl, d dVar, Object obj) {
                        this.$this_unsafeFlow = flowCollector;
                        this.this$0 = commonSettingsDataSourceImpl;
                        this.$this_default$inlined = dVar;
                        this.$default$inlined = obj;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public final Object emit(Object obj, Continuation continuation) {
                        C00871 c00871;
                        if (continuation instanceof C00871) {
                            c00871 = (C00871) continuation;
                            int i6 = c00871.label;
                            if ((i6 & Integer.MIN_VALUE) != 0) {
                                c00871.label = i6 - Integer.MIN_VALUE;
                            } else {
                                c00871 = new C00871(continuation);
                            }
                        } else {
                            c00871 = new C00871(continuation);
                        }
                        Object obj2 = c00871.result;
                        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        int i10 = c00871.label;
                        if (i10 == 0) {
                            a.l0(obj2);
                            FlowCollector flowCollector = this.$this_unsafeFlow;
                            f fVar = (f) obj;
                            CommonSettingsDataSourceImpl commonSettingsDataSourceImpl = this.this$0;
                            d dVar = this.$this_default$inlined;
                            Object objA = fVar.a(dVar);
                            Object obj3 = this.$default$inlined;
                            StringBuilder sbP = com.honeyspace.ui.common.parser.a.p("[default] common preference load : ", dVar, " = ", objA, ", ");
                            sbP.append(obj3);
                            LogTagBuildersKt.info(commonSettingsDataSourceImpl, sbP.toString());
                            Object objA2 = fVar.a(this.$this_default$inlined);
                            if (objA2 == null) {
                                objA2 = this.$default$inlined;
                            }
                            c00871.label = 1;
                            if (flowCollector.emit(objA2, c00871) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } else {
                            if (i10 != 1) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            a.l0(obj2);
                        }
                        return n.f17980a;
                    }
                }

                @Override // kotlinx.coroutines.flow.Flow
                public Object collect(FlowCollector<? super Object> flowCollector, Continuation continuation) {
                    Object objCollect = data.collect(new AnonymousClass2(flowCollector, commonSettingsDataSourceImpl2, dVar, obj2), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            };
            this.label = 1;
            obj = FlowKt.first(flow, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
        }
        return obj instanceof Boolean ? obj : this.$default;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
        return ((CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
