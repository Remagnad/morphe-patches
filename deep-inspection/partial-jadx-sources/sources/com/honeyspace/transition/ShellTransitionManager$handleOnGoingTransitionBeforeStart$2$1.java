package com.honeyspace.transition;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1", f = "ShellTransitionManager.kt", i = {}, l = {1187}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1 extends SuspendLambda implements um.e {
    final /* synthetic */ Runnable $launchRunnable;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        final /* synthetic */ Runnable $launchRunnable;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Runnable runnable, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$launchRunnable = runnable;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$launchRunnable, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            Runnable runnable = this.$launchRunnable;
            if (runnable != null) {
                runnable.run();
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1(ShellTransitionManager shellTransitionManager, Runnable runnable, Continuation<? super ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1> continuation) {
        super(2, continuation);
        this.this$0 = shellTransitionManager;
        this.$launchRunnable = runnable;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1(this.this$0, this.$launchRunnable, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineDispatcher coroutineDispatcher = this.this$0.mainImmediateDispatcher;
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$launchRunnable, null);
            this.label = 1;
            if (BuildersKt.withContext(coroutineDispatcher, anonymousClass1, this) == coroutine_suspended) {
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
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
