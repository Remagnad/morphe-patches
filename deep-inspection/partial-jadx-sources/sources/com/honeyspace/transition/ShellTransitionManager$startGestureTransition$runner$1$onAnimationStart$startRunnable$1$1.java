package com.honeyspace.transition;

import android.graphics.Rect;
import android.graphics.RectF;
import android.view.RemoteAnimationTarget;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.sdk.transition.RecentsAnimation;
import com.honeyspace.transition.remote.RecentsAnimationController;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1", f = "ShellTransitionManager.kt", i = {}, l = {698}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1 extends SuspendLambda implements um.e {
    final /* synthetic */ RemoteAnimationTarget[] $apps;
    final /* synthetic */ Rect $homeContentInsets;
    final /* synthetic */ RecentsAnimation $listener;
    final /* synthetic */ Rect $minimizedHomeBounds;
    final /* synthetic */ RemoteAnimationTarget[] $wallpapers;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        final /* synthetic */ RemoteAnimationTarget[] $apps;
        final /* synthetic */ Rect $homeContentInsets;
        final /* synthetic */ RecentsAnimation $listener;
        final /* synthetic */ Rect $minimizedHomeBounds;
        final /* synthetic */ RemoteAnimationTarget[] $wallpapers;
        int label;
        final /* synthetic */ ShellTransitionManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(ShellTransitionManager shellTransitionManager, RecentsAnimation recentsAnimation, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, Rect rect, Rect rect2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.this$0 = shellTransitionManager;
            this.$listener = recentsAnimation;
            this.$apps = remoteAnimationTargetArr;
            this.$wallpapers = remoteAnimationTargetArr2;
            this.$homeContentInsets = rect;
            this.$minimizedHomeBounds = rect2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, this.$listener, this.$apps, this.$wallpapers, this.$homeContentInsets, this.$minimizedHomeBounds, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            RectF rectF;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            RecentsAnimationController recentsAnimationController = this.this$0.recentsAnimationController;
            if (recentsAnimationController != null) {
                recentsAnimationController.start();
            }
            RecentsAnimation recentsAnimation = this.$listener;
            RemoteAnimationTarget[] remoteAnimationTargetArr = this.$apps;
            RemoteAnimationTarget[] remoteAnimationTargetArr2 = this.$wallpapers;
            Rect rect = this.$homeContentInsets;
            Rect rect2 = this.$minimizedHomeBounds;
            ShellTransitionManager.OpeningTransitionInfo openTransitionInfo = this.this$0.getOpenTransitionInfo();
            if (openTransitionInfo == null || (rectF = openTransitionInfo.getCurrentRect()) == null) {
                rectF = new RectF();
            }
            RectF rectF2 = rectF;
            ShellTransitionManager.OpeningTransitionInfo openTransitionInfo2 = this.this$0.getOpenTransitionInfo();
            recentsAnimation.onAnimationStart(null, remoteAnimationTargetArr, remoteAnimationTargetArr2, rect, rect2, rectF2, openTransitionInfo2 != null ? openTransitionInfo2.getCornerRadius() : QuickStepContract.getWindowCornerRadius(this.this$0.context));
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1(ShellTransitionManager shellTransitionManager, RecentsAnimation recentsAnimation, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, Rect rect, Rect rect2, Continuation<? super ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1> continuation) {
        super(2, continuation);
        this.this$0 = shellTransitionManager;
        this.$listener = recentsAnimation;
        this.$apps = remoteAnimationTargetArr;
        this.$wallpapers = remoteAnimationTargetArr2;
        this.$homeContentInsets = rect;
        this.$minimizedHomeBounds = rect2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1(this.this$0, this.$listener, this.$apps, this.$wallpapers, this.$homeContentInsets, this.$minimizedHomeBounds, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineDispatcher coroutineDispatcher = this.this$0.mainImmediateDispatcher;
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, this.$listener, this.$apps, this.$wallpapers, this.$homeContentInsets, this.$minimizedHomeBounds, null);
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
        return ((ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
