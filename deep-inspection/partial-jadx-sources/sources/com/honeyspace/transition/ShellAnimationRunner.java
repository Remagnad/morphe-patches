package com.honeyspace.transition;

import android.animation.AnimatorSet;
import android.content.ComponentName;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.RemoteAnimationTarget;
import android.window.PictureInPictureSurfaceTransaction;
import com.android.systemui.shared.recents.utilities.Utilities;
import com.android.systemui.shared.system.RemoteAnimationRunnerCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.anim.AnimationResult;
import com.honeyspace.transition.delegate.CancelAnimationDelegate;
import com.honeyspace.transition.delegate.ShellAnimationDelegate;
import com.honeyspace.transition.utils.RunnableList;
import gi.k;
import java.lang.ref.WeakReference;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class ShellAnimationRunner extends RemoteAnimationRunnerCompat implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1 DEFAULT_DELEGATE = new ShellAnimationDelegate() { // from class: com.honeyspace.transition.ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1
        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public void destroy() {
            ShellAnimationDelegate.DefaultImpls.destroy(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public void endAnimation() {
            ShellAnimationDelegate.DefaultImpls.endAnimation(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public ComponentName getComponentName() {
            return ShellAnimationDelegate.DefaultImpls.getComponentName(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public float getCornerRadius() {
            return ShellAnimationDelegate.DefaultImpls.getCornerRadius(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public RectF getCurrentRect() {
            return ShellAnimationDelegate.DefaultImpls.getCurrentRect(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public AnimatorSet getCurrentShellAnimator(Map<String, ? extends Object> map) {
            return ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator(this, map);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public int getLaunchId() {
            return ShellAnimationDelegate.DefaultImpls.getLaunchId(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public PictureInPictureSurfaceTransaction getPipTransaction() {
            return ShellAnimationDelegate.DefaultImpls.getPipTransaction(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public mm.f getProgress() {
            return ShellAnimationDelegate.DefaultImpls.getProgress(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate, com.android.systemui.animation.RemoteAnimationDelegate
        public void onAnimationCancelled() {
            ShellAnimationDelegate.DefaultImpls.onAnimationCancelled(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public void playAppEnterCancelRunnable() {
            ShellAnimationDelegate.DefaultImpls.playAppEnterCancelRunnable(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public void playTransferCallback() {
            ShellAnimationDelegate.DefaultImpls.playTransferCallback(this);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public void setCancelAnimationDelegate(CancelAnimationDelegate cancelAnimationDelegate) {
            ShellAnimationDelegate.DefaultImpls.setCancelAnimationDelegate(this, cancelAnimationDelegate);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public void setInfo(ShellTransition.Info info, LinkedHashMap<Integer, mm.f> linkedHashMap, RunnableList runnableList) {
            ShellAnimationDelegate.DefaultImpls.setInfo(this, info, linkedHashMap, runnableList);
        }

        @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
        public AnimatorSet getCurrentShellAnimator(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3) {
            return ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator(this, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, rectF, rectF2, f10, z2, z3);
        }

        @Override // com.android.systemui.animation.RemoteAnimationDelegate
        public void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, AnimationResult animationResult) {
            Log.i("ShellAnimationRunner", "DEFAULT_DELEGATE, onAnimationStart");
            if (animationResult != null) {
                animationResult.setAnimation(null, null);
            }
        }
    };
    private AnimationResult animationResult;
    private ShellAnimationDelegate delegate;
    private WeakReference<ShellAnimationDelegate> delegateWeak;
    private um.a endCallback;
    private final Handler handler;
    private final CoroutineScope scope;
    private um.a startCallback;
    private final String tag;
    private final CoroutineDispatcher transitionDispatcher;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellAnimationRunner$onAnimationCancelled$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.ShellAnimationRunner$onAnimationCancelled$1", f = "ShellAnimationRunner.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return ShellAnimationRunner.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ShellAnimationRunner.this.finishExistingAnimation();
            ShellAnimationRunner.this.getDelegate().onAnimationCancelled();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public ShellAnimationRunner(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "transitionDispatcher");
        this.scope = coroutineScope;
        this.transitionDispatcher = coroutineDispatcher;
        this.tag = "ShellAnimationRunner";
        this.handler = new Handler(Looper.getMainLooper());
        this.startCallback = ShellAnimationRunner$startCallback$1.INSTANCE;
        this.endCallback = ShellAnimationRunner$endCallback$1.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void finishExistingAnimation() {
        LogTagBuildersKt.info(this, "finishExistingAnimation, " + this.animationResult);
        AnimationResult animationResult = this.animationResult;
        if (animationResult != null) {
            animationResult.finish();
        }
        this.animationResult = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onAnimationStart$lambda$5(ShellAnimationRunner shellAnimationRunner, int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, Runnable runnable) {
        k.m(shellAnimationRunner, "this$0");
        shellAnimationRunner.startCallback.mo181invoke();
        shellAnimationRunner.finishExistingAnimation();
        AnimationResult animationResult = new AnimationResult(shellAnimationRunner.scope, shellAnimationRunner.transitionDispatcher);
        shellAnimationRunner.animationResult = animationResult;
        animationResult.setFinishRunnable(new c(0, shellAnimationRunner), new f.e(18, runnable, shellAnimationRunner));
        shellAnimationRunner.getDelegate().onAnimationStart(i6, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, shellAnimationRunner.animationResult);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onAnimationStart$lambda$5$lambda$3(ShellAnimationRunner shellAnimationRunner) {
        k.m(shellAnimationRunner, "this$0");
        shellAnimationRunner.animationResult = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onAnimationStart$lambda$5$lambda$4(Runnable runnable, ShellAnimationRunner shellAnimationRunner) {
        k.m(shellAnimationRunner, "this$0");
        if (runnable != null) {
            runnable.run();
        }
        BuildersKt__Builders_commonKt.launch$default(shellAnimationRunner.scope, Dispatchers.getMain(), null, new ShellAnimationRunner$onAnimationStart$r$1$2$1(shellAnimationRunner, null), 2, null);
    }

    public static /* synthetic */ void setDelegate$default(ShellAnimationRunner shellAnimationRunner, ShellAnimationDelegate shellAnimationDelegate, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        shellAnimationRunner.setDelegate(shellAnimationDelegate, z2);
    }

    public final ShellAnimationDelegate getDelegate() {
        ShellAnimationDelegate shellAnimationDelegate = this.delegate;
        if (shellAnimationDelegate != null) {
            return shellAnimationDelegate;
        }
        WeakReference<ShellAnimationDelegate> weakReference = this.delegateWeak;
        ShellAnimationDelegate shellAnimationDelegate2 = weakReference != null ? weakReference.get() : null;
        if (shellAnimationDelegate2 != null) {
            return shellAnimationDelegate2;
        }
        ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1 shellAnimationRunner$Companion$DEFAULT_DELEGATE$1 = DEFAULT_DELEGATE;
        k.k(shellAnimationRunner$Companion$DEFAULT_DELEGATE$1, "null cannot be cast to non-null type com.honeyspace.transition.delegate.ShellAnimationDelegate");
        return shellAnimationRunner$Companion$DEFAULT_DELEGATE$1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public void onAnimationCancelled() {
        LogTagBuildersKt.info(this, "onAnimationCancelled");
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getMain(), null, new AnonymousClass1(null), 2, null);
    }

    @Override // com.android.systemui.shared.system.RemoteAnimationRunnerCompat
    public void onAnimationStart(final int i6, final RemoteAnimationTarget[] remoteAnimationTargetArr, final RemoteAnimationTarget[] remoteAnimationTargetArr2, final RemoteAnimationTarget[] remoteAnimationTargetArr3, final Runnable runnable) {
        int i10 = 0;
        if (remoteAnimationTargetArr != null) {
            int length = remoteAnimationTargetArr.length;
            int i11 = 0;
            int i12 = 0;
            while (i11 < length) {
                RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr[i11];
                int i13 = i12 + 1;
                int i14 = remoteAnimationTarget.taskId;
                int i15 = remoteAnimationTarget.mode;
                StringBuilder sbS = android.support.v4.media.e.s("[onAnimationStart] appTarget(", i12, ") : taskId-", i14, ", mode-");
                sbS.append(i15);
                LogTagBuildersKt.info(this, sbS.toString());
                i11++;
                i12 = i13;
            }
        }
        if (remoteAnimationTargetArr2 != null) {
            int length2 = remoteAnimationTargetArr2.length;
            int i16 = 0;
            int i17 = 0;
            while (i16 < length2) {
                RemoteAnimationTarget remoteAnimationTarget2 = remoteAnimationTargetArr2[i16];
                int i18 = i17 + 1;
                int i19 = remoteAnimationTarget2.taskId;
                int i20 = remoteAnimationTarget2.mode;
                StringBuilder sbS2 = android.support.v4.media.e.s("[onAnimationStart] wallpaperTarget(", i17, ") : taskId-", i19, ", mode-");
                sbS2.append(i20);
                LogTagBuildersKt.info(this, sbS2.toString());
                i16++;
                i17 = i18;
            }
        }
        if (remoteAnimationTargetArr3 != null) {
            int length3 = remoteAnimationTargetArr3.length;
            int i21 = 0;
            while (i10 < length3) {
                RemoteAnimationTarget remoteAnimationTarget3 = remoteAnimationTargetArr3[i10];
                int i22 = i21 + 1;
                int i23 = remoteAnimationTarget3.taskId;
                int i24 = remoteAnimationTarget3.mode;
                StringBuilder sbS3 = android.support.v4.media.e.s("[onAnimationStart] nonAppTarget(", i21, ") : taskId-", i23, ", mode-");
                sbS3.append(i24);
                LogTagBuildersKt.info(this, sbS3.toString());
                i10++;
                i21 = i22;
            }
        }
        Utilities.postAtFrontOfQueueAsynchronously(this.handler, new Runnable() { // from class: com.honeyspace.transition.b
            @Override // java.lang.Runnable
            public final void run() {
                ShellAnimationRunner.onAnimationStart$lambda$5(this.f6395e, i6, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, runnable);
            }
        });
    }

    public final void setCallbacks(um.a aVar, um.a aVar2) {
        k.m(aVar, "startCallback");
        k.m(aVar2, "endCallback");
        this.startCallback = aVar;
        this.endCallback = aVar2;
    }

    public final void setDelegate(ShellAnimationDelegate shellAnimationDelegate, boolean z2) {
        if (z2) {
            this.delegate = shellAnimationDelegate;
        } else {
            this.delegateWeak = new WeakReference<>(shellAnimationDelegate);
        }
    }
}
