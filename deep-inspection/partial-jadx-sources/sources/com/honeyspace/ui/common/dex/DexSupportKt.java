package com.honeyspace.ui.common.dex;

import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.entity.HoneyPot;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class DexSupportKt {

    /* JADX INFO: renamed from: com.honeyspace.ui.common.dex.DexSupportKt$toggleAppsForDex$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.dex.DexSupportKt$toggleAppsForDex$1", f = "DexSupport.kt", i = {}, l = {17}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ HoneySharedData $honeySharedData;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(HoneySharedData honeySharedData, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$honeySharedData = honeySharedData;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$honeySharedData, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(this.$honeySharedData, "UpdatePanelWindow");
                if (event != null) {
                    PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.OVERLAY_APPS, null, PanelState.TOGGLE, null, 8, null);
                    this.label = 1;
                    if (event.emit(panelStateInfo, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final void toggleAppsForDex(HoneyPot honeyPot, CoroutineScope coroutineScope, HoneySharedData honeySharedData) {
        k.m(honeyPot, "<this>");
        k.m(coroutineScope, "scope");
        k.m(honeySharedData, "honeySharedData");
        if (honeyPot.getHoneySpaceInfo().isDexSpace()) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(honeySharedData, null), 3, null);
        }
    }
}
