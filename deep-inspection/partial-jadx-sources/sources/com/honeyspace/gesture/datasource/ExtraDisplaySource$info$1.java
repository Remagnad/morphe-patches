package com.honeyspace.gesture.datasource;

import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.res.Configuration;
import android.hardware.devicestate.DeviceStateManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.ExtraDisplayInfo;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.ExtraDisplaySource$info$1", f = "ExtraDisplaySource.kt", i = {}, l = {110}, m = "invokeSuspend", n = {}, s = {})
public final class ExtraDisplaySource$info$1 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ ExtraDisplaySource this$0;

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.ExtraDisplaySource$info$1$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        final /* synthetic */ ExtraDisplaySource$info$1$componentCallbacks$1 $componentCallbacks;
        final /* synthetic */ ExtraDisplaySource$info$1$deviceStateCallback$1 $deviceStateCallback;
        final /* synthetic */ ExtraDisplaySource this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(ExtraDisplaySource extraDisplaySource, ExtraDisplaySource$info$1$deviceStateCallback$1 extraDisplaySource$info$1$deviceStateCallback$1, ExtraDisplaySource$info$1$componentCallbacks$1 extraDisplaySource$info$1$componentCallbacks$1) {
            super(0);
            this.this$0 = extraDisplaySource;
            this.$deviceStateCallback = extraDisplaySource$info$1$deviceStateCallback$1;
            this.$componentCallbacks = extraDisplaySource$info$1$componentCallbacks$1;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m68invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m68invoke() {
            LogTagBuildersKt.info(this.this$0, "Gesture extraDisplayInfo monitor close");
            this.this$0.deviceStateManager.unregisterCallback(this.$deviceStateCallback);
            Context windowContext = this.this$0.getWindowContext();
            if (windowContext != null) {
                windowContext.unregisterComponentCallbacks(this.$componentCallbacks);
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExtraDisplaySource$info$1(ExtraDisplaySource extraDisplaySource, Continuation<? super ExtraDisplaySource$info$1> continuation) {
        super(2, continuation);
        this.this$0 = extraDisplaySource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        ExtraDisplaySource$info$1 extraDisplaySource$info$1 = new ExtraDisplaySource$info$1(this.this$0, continuation);
        extraDisplaySource$info$1.L$0 = obj;
        return extraDisplaySource$info$1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v2, types: [com.honeyspace.gesture.datasource.ExtraDisplaySource$info$1$deviceStateCallback$1] */
    /* JADX WARN: Type inference failed for: r3v4, types: [android.content.ComponentCallbacks, com.honeyspace.gesture.datasource.ExtraDisplaySource$info$1$componentCallbacks$1] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            final ProducerScope producerScope = (ProducerScope) this.L$0;
            LogTagBuildersKt.info(this.this$0, "Gesture extraDisplayInfo monitor start");
            final ExtraDisplaySource extraDisplaySource = this.this$0;
            ?? r10 = new DeviceStateManager.DeviceStateCallback() { // from class: com.honeyspace.gesture.datasource.ExtraDisplaySource$info$1$deviceStateCallback$1
                public void onStateChanged(int i10) {
                    if (extraDisplaySource.supportExtraDisplay) {
                        LogTagBuildersKt.info(extraDisplaySource, "onStateChanged, state = " + i10);
                        extraDisplaySource.foldState = i10;
                        ProducerScope<ExtraDisplayInfo> producerScope2 = producerScope;
                        ExtraDisplayInfo extraDisplayInfoLoadInfo = extraDisplaySource.loadInfo();
                        LogTagBuildersKt.info(extraDisplaySource, extraDisplayInfoLoadInfo.toString());
                        producerScope2.mo204trySendJP2dKIU(extraDisplayInfoLoadInfo);
                    }
                }
            };
            this.this$0.deviceStateManager.registerCallback(ExecutorsKt.asExecutor(Dispatchers.getDefault()), (DeviceStateManager.DeviceStateCallback) r10);
            final ExtraDisplaySource extraDisplaySource2 = this.this$0;
            ?? r11 = new ComponentCallbacks() { // from class: com.honeyspace.gesture.datasource.ExtraDisplaySource$info$1$componentCallbacks$1
                @Override // android.content.ComponentCallbacks
                public void onConfigurationChanged(Configuration configuration) {
                    gi.k.m(configuration, "newConfig");
                    if (extraDisplaySource2.supportExtraDisplay) {
                        LogTagBuildersKt.info(extraDisplaySource2, "onConfigurationChanged");
                        ProducerScope<ExtraDisplayInfo> producerScope2 = producerScope;
                        ExtraDisplayInfo extraDisplayInfoLoadInfo = extraDisplaySource2.loadInfo();
                        LogTagBuildersKt.info(extraDisplaySource2, extraDisplayInfoLoadInfo.toString());
                        producerScope2.mo204trySendJP2dKIU(extraDisplayInfoLoadInfo);
                    }
                }

                @Override // android.content.ComponentCallbacks
                public void onLowMemory() {
                }
            };
            Context windowContext = this.this$0.getWindowContext();
            if (windowContext != 0) {
                windowContext.registerComponentCallbacks(r11);
            }
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, r10, r11);
            this.label = 1;
            if (ProduceKt.awaitClose(producerScope, anonymousClass1, this) == coroutine_suspended) {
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
    public final Object invoke(ProducerScope<? super ExtraDisplayInfo> producerScope, Continuation<? super n> continuation) {
        return ((ExtraDisplaySource$info$1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
    }
}
