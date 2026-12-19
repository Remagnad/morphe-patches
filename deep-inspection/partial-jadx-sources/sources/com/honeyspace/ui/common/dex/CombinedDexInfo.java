package com.honeyspace.ui.common.dex;

import android.view.Display;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class CombinedDexInfo {
    private final DisplayHelper displayHelper;
    private final HoneySharedData honeySharedData;
    private final boolean isDexSpace;
    private final StateFlow<Boolean> isDockedTaskbar;
    private final CoroutineScope scope;
    private final HoneySpaceInfo spaceInfo;

    @Inject
    public CombinedDexInfo(HoneySpaceInfo honeySpaceInfo, HoneySharedData honeySharedData, CoroutineScope coroutineScope, DisplayHelper displayHelper) {
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(honeySharedData, "honeySharedData");
        k.m(coroutineScope, "scope");
        k.m(displayHelper, "displayHelper");
        this.spaceInfo = honeySpaceInfo;
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
        this.displayHelper = displayHelper;
        final MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "IsNewDex");
        if (state == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        this.isDockedTaskbar = FlowKt.stateIn(new Flow<Boolean>() { // from class: com.honeyspace.ui.common.dex.CombinedDexInfo$special$$inlined$map$1

            /* JADX INFO: renamed from: com.honeyspace.ui.common.dex.CombinedDexInfo$special$$inlined$map$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements FlowCollector {
                final /* synthetic */ FlowCollector $this_unsafeFlow;
                final /* synthetic */ CombinedDexInfo this$0;

                /* JADX INFO: renamed from: com.honeyspace.ui.common.dex.CombinedDexInfo$special$$inlined$map$1$2$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.ui.common.dex.CombinedDexInfo$special$$inlined$map$1$2", f = "CombinedDexInfo.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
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

                public AnonymousClass2(FlowCollector flowCollector, CombinedDexInfo combinedDexInfo) {
                    this.$this_unsafeFlow = flowCollector;
                    this.this$0 = combinedDexInfo;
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
                        a.l0(obj2);
                        FlowCollector flowCollector = this.$this_unsafeFlow;
                        Boolean boolBoxBoolean = Boxing.boxBoolean(((Boolean) obj).booleanValue() || this.this$0.spaceInfo.isDexSpace());
                        anonymousClass1.label = 1;
                        if (flowCollector.emit(boolBoxBoolean, anonymousClass1) == coroutine_suspended) {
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
            public Object collect(FlowCollector<? super Boolean> flowCollector, Continuation continuation) {
                Object objCollect = state.collect(new AnonymousClass2(flowCollector, this), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
            }
        }, coroutineScope, SharingStarted.Companion.WhileSubscribed$default(SharingStarted.Companion, 0L, 0L, 3, null), Boolean.valueOf(getFloatingTaskbarCondition()));
        this.isDexSpace = honeySpaceInfo.isDexSpace();
    }

    private final boolean getFloatingTaskbarCondition() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.honeySharedData, "IsNewDex");
        return (state != null && ((Boolean) state.getValue()).booleanValue()) || this.spaceInfo.isDexSpace();
    }

    public final Display getPrimaryDisplay() {
        Display classicDexDisplay;
        return (!this.isDexSpace || (classicDexDisplay = this.displayHelper.getClassicDexDisplay()) == null) ? this.displayHelper.getBuiltInDisplay() : classicDexDisplay;
    }

    public final int getPrimaryDisplayId() {
        return getPrimaryDisplay().getDisplayId();
    }

    public final boolean isDexSpace() {
        return this.isDexSpace;
    }

    public final StateFlow<Boolean> isDockedTaskbar() {
        return this.isDockedTaskbar;
    }
}
