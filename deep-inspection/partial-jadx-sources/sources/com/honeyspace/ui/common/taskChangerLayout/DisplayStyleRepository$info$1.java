package com.honeyspace.ui.common.taskChangerLayout;

import android.content.ComponentCallbacks;
import android.content.res.Configuration;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;
import um.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.DisplayStyleRepository$info$1", f = "DisplayStyleRepository.kt", i = {}, l = {65}, m = "invokeSuspend", n = {}, s = {})
public final class DisplayStyleRepository$info$1 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ DisplayStyleRepository this$0;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.DisplayStyleRepository$info$1$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        final /* synthetic */ DisplayStyleRepository$info$1$listener$1 $listener;
        final /* synthetic */ DisplayStyleRepository this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(DisplayStyleRepository displayStyleRepository, DisplayStyleRepository$info$1$listener$1 displayStyleRepository$info$1$listener$1) {
            super(0);
            this.this$0 = displayStyleRepository;
            this.$listener = displayStyleRepository$info$1$listener$1;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m176invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m176invoke() {
            LogTagBuildersKt.info(this.this$0, "Recent displayStyle monitor close");
            this.this$0.getWindowContext().unregisterComponentCallbacks(this.$listener);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DisplayStyleRepository$info$1(DisplayStyleRepository displayStyleRepository, Continuation<? super DisplayStyleRepository$info$1> continuation) {
        super(2, continuation);
        this.this$0 = displayStyleRepository;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        DisplayStyleRepository$info$1 displayStyleRepository$info$1 = new DisplayStyleRepository$info$1(this.this$0, continuation);
        displayStyleRepository$info$1.L$0 = obj;
        return displayStyleRepository$info$1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v2, types: [android.content.ComponentCallbacks, com.honeyspace.ui.common.taskChangerLayout.DisplayStyleRepository$info$1$listener$1] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            final ProducerScope producerScope = (ProducerScope) this.L$0;
            LogTagBuildersKt.info(this.this$0, "Recent displayStyle monitor start");
            final DisplayStyleRepository displayStyleRepository = this.this$0;
            ?? r10 = new ComponentCallbacks() { // from class: com.honeyspace.ui.common.taskChangerLayout.DisplayStyleRepository$info$1$listener$1
                @Override // android.content.ComponentCallbacks
                public void onConfigurationChanged(Configuration configuration) {
                    gi.k.m(configuration, "newConfig");
                    LogTagBuildersKt.info(displayStyleRepository, "onConfigurationChanged");
                    ProducerScope<DisplayStyle> producerScope2 = producerScope;
                    DisplayStyle displayStyleLoadDisplayStyle = displayStyleRepository.loadDisplayStyle();
                    LogTagBuildersKt.info(displayStyleRepository, displayStyleLoadDisplayStyle.toString());
                    producerScope2.mo204trySendJP2dKIU(displayStyleLoadDisplayStyle);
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
    public final Object invoke(ProducerScope<? super DisplayStyle> producerScope, Continuation<? super n> continuation) {
        return ((DisplayStyleRepository$info$1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
    }
}
