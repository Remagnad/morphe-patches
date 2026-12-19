package com.honeyspace.ui.common.preference;

import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import j1.d;
import j1.f;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1 implements Flow<Object> {
    final /* synthetic */ Object $default$inlined;
    final /* synthetic */ d $this_default$inlined;
    final /* synthetic */ Flow $this_unsafeTransform$inlined;
    final /* synthetic */ CommonSettingsDataSourceImpl this$0;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1$2, reason: invalid class name */
    public static final class AnonymousClass2<T> implements FlowCollector {
        final /* synthetic */ Object $default$inlined;
        final /* synthetic */ d $this_default$inlined;
        final /* synthetic */ FlowCollector $this_unsafeFlow;
        final /* synthetic */ CommonSettingsDataSourceImpl this$0;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1$2", f = "CommonSettingsDataSourceImpl.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
        public static final class AnonymousClass1 extends ContinuationImpl {
            Object L$0;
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
                anonymousClass1.label = 1;
                if (flowCollector.emit(objA2, anonymousClass1) == coroutine_suspended) {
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

        /* JADX WARN: Multi-variable type inference failed */
        public final Object emit$$forInline(Object obj, Continuation continuation) {
            new AnonymousClass1(continuation);
            FlowCollector flowCollector = this.$this_unsafeFlow;
            f fVar = (f) obj;
            CommonSettingsDataSourceImpl commonSettingsDataSourceImpl = this.this$0;
            d dVar = this.$this_default$inlined;
            Object objA = fVar.a(dVar);
            Object obj2 = this.$default$inlined;
            StringBuilder sbP = com.honeyspace.ui.common.parser.a.p("[default] common preference load : ", dVar, " = ", objA, ", ");
            sbP.append(obj2);
            LogTagBuildersKt.info(commonSettingsDataSourceImpl, sbP.toString());
            Object objA2 = fVar.a(this.$this_default$inlined);
            if (objA2 == null) {
                objA2 = this.$default$inlined;
            }
            flowCollector.emit(objA2, continuation);
            return n.f17980a;
        }
    }

    public CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1(Flow flow, CommonSettingsDataSourceImpl commonSettingsDataSourceImpl, d dVar, Object obj) {
        this.$this_unsafeTransform$inlined = flow;
        this.this$0 = commonSettingsDataSourceImpl;
        this.$this_default$inlined = dVar;
        this.$default$inlined = obj;
    }

    @Override // kotlinx.coroutines.flow.Flow
    public Object collect(FlowCollector<? super Object> flowCollector, Continuation continuation) {
        k.Y();
        throw null;
    }

    public Object collect$$forInline(FlowCollector flowCollector, Continuation continuation) {
        new ContinuationImpl(continuation) { // from class: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1.1
            int label;
            /* synthetic */ Object result;

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                this.result = obj;
                this.label |= Integer.MIN_VALUE;
                return CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1.this.collect(null, this);
            }
        };
        k.Y();
        throw null;
    }
}
