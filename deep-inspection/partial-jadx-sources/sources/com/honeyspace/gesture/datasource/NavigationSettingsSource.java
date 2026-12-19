package com.honeyspace.gesture.datasource;

import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class NavigationSettingsSource {
    private final StateFlow<Boolean> blockGesturesWithSpen;
    private final CoroutineScope scope;

    @Inject
    public NavigationSettingsSource(CoroutineScope coroutineScope, GlobalSettingsDataSource globalSettingsDataSource) {
        k.m(coroutineScope, "scope");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.scope = coroutineScope;
        final StateFlow stateFlow = globalSettingsDataSource.get(new SettingsKey(SettingsKey.Type.GLOBAL, "navigation_bar_block_gestures_with_spen", SettingsKey.Data.INT, 0));
        this.blockGesturesWithSpen = FlowKt.stateIn(new Flow<Boolean>() { // from class: com.honeyspace.gesture.datasource.NavigationSettingsSource$special$$inlined$map$1

            /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.NavigationSettingsSource$special$$inlined$map$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements FlowCollector {
                final /* synthetic */ FlowCollector $this_unsafeFlow;

                /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.NavigationSettingsSource$special$$inlined$map$1$2$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.gesture.datasource.NavigationSettingsSource$special$$inlined$map$1$2", f = "NavigationSettingsSource.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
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
                        Integer num = (Integer) obj;
                        Boolean boolBoxBoolean = Boxing.boxBoolean(num != null && num.intValue() == 1);
                        anonymousClass1.label = 1;
                        if (flowCollector.emit(boolBoxBoolean, anonymousClass1) == coroutine_suspended) {
                            return coroutine_suspended;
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
            public Object collect(FlowCollector<? super Boolean> flowCollector, Continuation continuation) {
                Object objCollect = stateFlow.collect(new AnonymousClass2(flowCollector), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
            }
        }, coroutineScope, SharingStarted.Companion.getEagerly(), Boolean.TRUE);
    }

    public final StateFlow<Boolean> getBlockGesturesWithSpen() {
        return this.blockGesturesWithSpen;
    }
}
