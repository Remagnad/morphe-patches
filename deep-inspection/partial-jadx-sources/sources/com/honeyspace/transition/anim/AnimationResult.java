package com.honeyspace.transition.anim;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.content.Context;
import android.view.IRemoteAnimationFinishedCallback;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class AnimationResult extends IRemoteAnimationFinishedCallback.Stub implements LogTag {
    private AnimatorSet animator;
    private Runnable asyncFinishRunnable;
    private Runnable completeCallback;
    private boolean finished;
    private boolean initialized;
    private final CoroutineScope scope;
    private Runnable syncFinishRunnable;
    private final String tag;
    private final CoroutineDispatcher transitionDispatcher;

    /* JADX INFO: renamed from: com.honeyspace.transition.anim.AnimationResult$finish$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.anim.AnimationResult$finish$1", f = "AnimationResult.kt", i = {}, l = {47}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.transition.anim.AnimationResult$finish$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.transition.anim.AnimationResult$finish$1$1", f = "AnimationResult.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00501 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ AnimationResult this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00501(AnimationResult animationResult, Continuation<? super C00501> continuation) {
                super(2, continuation);
                this.this$0 = animationResult;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00501(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                Runnable completeCallback = this.this$0.getCompleteCallback();
                if (completeCallback != null) {
                    completeCallback.run();
                }
                LogTagBuildersKt.info(this.this$0, "completeCallback run");
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00501) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AnimationResult.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                Runnable runnable = AnimationResult.this.asyncFinishRunnable;
                if (runnable != null) {
                    runnable.run();
                }
                LogTagBuildersKt.info(AnimationResult.this, "asyncFinishRunnable run");
                MainCoroutineDispatcher main = Dispatchers.getMain();
                C00501 c00501 = new C00501(AnimationResult.this, null);
                this.label = 1;
                if (BuildersKt.withContext(main, c00501, this) == coroutine_suspended) {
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public AnimationResult(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "transitionDispatcher");
        this.scope = coroutineScope;
        this.transitionDispatcher = coroutineDispatcher;
        this.tag = "AnimationResult";
    }

    public final void finish() {
        LogTagBuildersKt.info(this, "finish, " + this.finished);
        if (this.finished) {
            return;
        }
        Runnable runnable = this.syncFinishRunnable;
        if (runnable == null) {
            k.Z("syncFinishRunnable");
            throw null;
        }
        runnable.run();
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new AnonymousClass1(null), 2, null);
        this.finished = true;
    }

    public final AnimatorSet getAnimator() {
        return this.animator;
    }

    public final Runnable getCompleteCallback() {
        return this.completeCallback;
    }

    public final boolean getFinished() {
        return this.finished;
    }

    public final boolean getInitialized() {
        return this.initialized;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public void onAnimationFinished() {
        Runnable runnable = this.asyncFinishRunnable;
        if (runnable != null) {
            runnable.run();
        }
    }

    public final void setAnimation(AnimatorSet animatorSet, Context context) {
        setAnimation(animatorSet, context, null, true);
    }

    public final void setAnimator(AnimatorSet animatorSet) {
        this.animator = animatorSet;
    }

    public final void setCompleteCallback(Runnable runnable) {
        this.completeCallback = runnable;
    }

    public final void setFinishRunnable(Runnable runnable, Runnable runnable2) {
        k.m(runnable, "sync");
        this.syncFinishRunnable = runnable;
        this.asyncFinishRunnable = runnable2;
    }

    public final void setFinished(boolean z2) {
        this.finished = z2;
    }

    public final void setInitialized(boolean z2) {
        this.initialized = z2;
    }

    public final void setAnimation(AnimatorSet animatorSet, Context context, Runnable runnable, boolean z2) {
        n nVar;
        if (!(!this.initialized)) {
            throw new IllegalStateException("Animation already initialized".toString());
        }
        LogTagBuildersKt.info(this, "setAnimation, animation: " + (animatorSet == null));
        this.initialized = true;
        this.completeCallback = runnable;
        this.animator = animatorSet;
        if (animatorSet != null) {
            if (this.finished) {
                animatorSet.start();
                animatorSet.end();
                Runnable runnable2 = this.completeCallback;
                if (runnable2 != null) {
                    runnable2.run();
                }
            } else {
                animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.anim.AnimationResult$setAnimation$2$1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animation");
                        this.this$0.finish();
                    }
                });
                animatorSet.start();
            }
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            finish();
        }
    }
}
