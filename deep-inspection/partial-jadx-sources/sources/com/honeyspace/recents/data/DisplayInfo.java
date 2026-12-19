package com.honeyspace.recents.data;

import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.res.Configuration;
import android.hardware.display.DisplayManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.d;
import mm.n;
import um.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class DisplayInfo implements LogTag {
    private final Context context;
    private final d displayManager$delegate;
    private final String tag;
    private final d windowContext$delegate;

    /* JADX INFO: renamed from: com.honeyspace.recents.data.DisplayInfo$createCallback$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.recents.data.DisplayInfo$createCallback$1", f = "DisplayInfo.kt", i = {}, l = {53}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.recents.data.DisplayInfo$createCallback$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C00461 extends k implements a {
            final /* synthetic */ DisplayInfo$createCallback$1$listener$1 $listener;
            final /* synthetic */ DisplayInfo this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00461(DisplayInfo displayInfo, DisplayInfo$createCallback$1$listener$1 displayInfo$createCallback$1$listener$1) {
                super(0);
                this.this$0 = displayInfo;
                this.$listener = displayInfo$createCallback$1$listener$1;
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public /* bridge */ /* synthetic */ Object mo181invoke() {
                m100invoke();
                return n.f17980a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m100invoke() {
                this.this$0.getWindowContext().unregisterComponentCallbacks(this.$listener);
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = DisplayInfo.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r1v2, types: [android.content.ComponentCallbacks, com.honeyspace.recents.data.DisplayInfo$createCallback$1$listener$1] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final ProducerScope producerScope = (ProducerScope) this.L$0;
                LogTagBuildersKt.info(DisplayInfo.this, "displayInfo ComponentCallbacks");
                final DisplayInfo displayInfo = DisplayInfo.this;
                ?? r10 = new ComponentCallbacks() { // from class: com.honeyspace.recents.data.DisplayInfo$createCallback$1$listener$1
                    @Override // android.content.ComponentCallbacks
                    public void onConfigurationChanged(Configuration configuration) {
                        gi.k.m(configuration, "newConfig");
                        LogTagBuildersKt.info(displayInfo, "onConfigurationChanged " + configuration.semDisplayDeviceType);
                        producerScope.mo204trySendJP2dKIU(Integer.valueOf(configuration.semDisplayDeviceType));
                    }

                    @Override // android.content.ComponentCallbacks
                    public void onLowMemory() {
                    }
                };
                DisplayInfo.this.getWindowContext().registerComponentCallbacks(r10);
                C00461 c00461 = new C00461(DisplayInfo.this, r10);
                this.label = 1;
                if (ProduceKt.awaitClose(producerScope, c00461, this) == coroutine_suspended) {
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
        public final Object invoke(ProducerScope<? super Integer> producerScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public DisplayInfo(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.context = context;
        this.tag = "DisplayInfo";
        this.displayManager$delegate = gi.k.G(new DisplayInfo$displayManager$2(this));
        this.windowContext$delegate = gi.k.G(new DisplayInfo$windowContext$2(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Context createWindowContext() {
        Context contextCreateWindowContext = this.context.createWindowContext(getDisplayManager().getDisplay(0), 2, null);
        gi.k.l(contextCreateWindowContext, "context.createWindowCont…           null\n        )");
        return contextCreateWindowContext;
    }

    private final DisplayManager getDisplayManager() {
        Object value = this.displayManager$delegate.getValue();
        gi.k.l(value, "<get-displayManager>(...)");
        return (DisplayManager) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Context getWindowContext() {
        return (Context) this.windowContext$delegate.getValue();
    }

    public final Flow<Integer> createCallback() {
        return FlowKt.callbackFlow(new AnonymousClass1(null));
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
