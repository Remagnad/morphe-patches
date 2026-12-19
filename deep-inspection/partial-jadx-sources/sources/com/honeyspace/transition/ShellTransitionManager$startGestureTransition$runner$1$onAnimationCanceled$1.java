package com.honeyspace.transition;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.transition.RecentsAnimation;
import com.honeyspace.transition.remote.RecentsAnimationController;
import java.util.HashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1 extends SuspendLambda implements um.e {
    final /* synthetic */ RecentsAnimation $listener;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1(ShellTransitionManager shellTransitionManager, RecentsAnimation recentsAnimation, Continuation<? super ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1> continuation) {
        super(2, continuation);
        this.this$0 = shellTransitionManager;
        this.$listener = recentsAnimation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1 shellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1 = new ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1(this.this$0, this.$listener, continuation);
        shellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1.L$0 = obj;
        return shellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0031  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        n nVar;
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        RecentsAnimationController recentsAnimationController = this.this$0.recentsAnimationController;
        n nVar2 = n.f17980a;
        if (recentsAnimationController != null) {
            recentsAnimationController.cancel();
            nVar = nVar2;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            ShellTransitionManager shellTransitionManager = this.this$0;
            ShellTransitionManager.OpeningTransitionInfo openTransitionInfo = shellTransitionManager.getOpenTransitionInfo();
            if (openTransitionInfo != null) {
                z2 = openTransitionInfo.getOpenOngoing();
            }
            if (z2 && !shellTransitionManager.getScreenMgr().isNormalHomescreen()) {
                shellTransitionManager.getScreenMgr().gotoScreen(HomeScreen.Normal.INSTANCE);
            }
            shellTransitionManager.executeRestRunnables();
        }
        this.$listener.onAnimationCanceled(new HashMap<>());
        this.this$0.setRunningGestureTransition(false);
        return nVar2;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
