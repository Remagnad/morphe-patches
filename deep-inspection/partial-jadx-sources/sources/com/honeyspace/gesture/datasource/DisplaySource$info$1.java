package com.honeyspace.gesture.datasource;

import android.content.ComponentCallbacks;
import android.content.res.Configuration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.DisplayInfo;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.DisplaySource$info$1", f = "DisplaySource.kt", i = {}, l = {95}, m = "invokeSuspend", n = {}, s = {})
public final class DisplaySource$info$1 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ DisplaySource this$0;

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.DisplaySource$info$1$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        final /* synthetic */ DisplaySource$info$1$listener$1 $listener;
        final /* synthetic */ DisplaySource this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(DisplaySource displaySource, DisplaySource$info$1$listener$1 displaySource$info$1$listener$1) {
            super(0);
            this.this$0 = displaySource;
            this.$listener = displaySource$info$1$listener$1;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m67invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m67invoke() {
            LogTagBuildersKt.info(this.this$0, "Gesture displayInfo monitor close");
            this.this$0.getWindowContext().unregisterComponentCallbacks(this.$listener);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplaySource$info$1(DisplaySource displaySource, Continuation<? super DisplaySource$info$1> continuation) {
        super(2, continuation);
        this.this$0 = displaySource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        DisplaySource$info$1 displaySource$info$1 = new DisplaySource$info$1(this.this$0, continuation);
        displaySource$info$1.L$0 = obj;
        return displaySource$info$1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v2, types: [android.content.ComponentCallbacks, com.honeyspace.gesture.datasource.DisplaySource$info$1$listener$1] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            final ProducerScope producerScope = (ProducerScope) this.L$0;
            LogTagBuildersKt.info(this.this$0, "Gesture displayInfo monitor start");
            final DisplaySource displaySource = this.this$0;
            ?? r10 = new ComponentCallbacks() { // from class: com.honeyspace.gesture.datasource.DisplaySource$info$1$listener$1
                @Override // android.content.ComponentCallbacks
                public void onConfigurationChanged(Configuration configuration) {
                    gi.k.m(configuration, "newConfig");
                    LogTagBuildersKt.info(displaySource, "onConfigurationChanged");
                    ProducerScope<DisplayInfo> producerScope2 = producerScope;
                    DisplayInfo displayInfoLoadInfo = displaySource.loadInfo();
                    LogTagBuildersKt.info(displaySource, displayInfoLoadInfo.toString());
                    producerScope2.mo204trySendJP2dKIU(displayInfoLoadInfo);
                }

                @Override // android.content.ComponentCallbacks
                public void onLowMemory() {
                }
            };
            this.this$0.getWindowContext().registerComponentCallbacks(r10);
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, r10);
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
    public final Object invoke(ProducerScope<? super DisplayInfo> producerScope, Continuation<? super n> continuation) {
        return ((DisplaySource$info$1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
    }
}
