package com.honeyspace.transition;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.IBinder;
import android.os.RemoteException;
import android.view.Display;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.window.IRemoteTransition;
import android.window.IRemoteTransitionFinishedCallback;
import android.window.TransitionInfo;
import android.window.WindowContainerTransaction;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.InteractionJankMonitorWrapper;
import com.android.systemui.shared.system.RemoteAnimationTargetCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.transition.utils.SurfaceTransactionApplier;
import com.honeyspace.transition.utils.TaskLaunchTransition;
import com.honeyspace.transition.utils.TransitionUtils;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import mm.n;
import nm.j;

/* JADX INFO: loaded from: classes.dex */
public final class SplitTaskShellTransitionRunner extends IRemoteTransition.Stub implements LogTag {
    public static final Companion Companion = new Companion(null);
    public static final int DEGREE_270 = 3;
    public static final int PRIMARY = 0;
    public static final long RECENTS_LAUNCH_DURATION_MS = 336;
    public static final int SECONDARY = 1;
    public static final long SPLIT_DIVIDER_ANIM_DURATION_MS = 100;
    public static final int TERTIARY = 2;
    private um.a animEndCallback;
    private um.a animStartCallback;
    private boolean animate;
    private int cellPosition;
    public um.a endCallback;
    private float initialWindowRadius;
    public um.c progressCallback;
    private final CoroutineScope scope;
    private Animator sideLaunchAnimator;
    private final String tag;
    public View targetView;
    private List<Rect> thumbnailRect;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.SplitTaskShellTransitionRunner$startAnimation$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.SplitTaskShellTransitionRunner$startAnimation$1", f = "SplitTaskShellTransitionRunner.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02291 extends SuspendLambda implements um.e {
        final /* synthetic */ Runnable $finishAdapter;
        final /* synthetic */ TransitionInfo $info;
        final /* synthetic */ SurfaceControl.Transaction $t;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02291(TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, Runnable runnable, Continuation<? super C02291> continuation) {
            super(2, continuation);
            this.$info = transitionInfo;
            this.$t = transaction;
            this.$finishAdapter = runnable;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SplitTaskShellTransitionRunner.this.new C02291(this.$info, this.$t, this.$finishAdapter, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            SplitTaskShellTransitionRunner.this.composeRecentsSplitLaunchAnimator(this.$info, this.$t, this.$finishAdapter);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02291) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public SplitTaskShellTransitionRunner(CoroutineScope coroutineScope) {
        k.m(coroutineScope, "scope");
        this.scope = coroutineScope;
        this.tag = "SplitTaskShellTransitionRunner";
        this.thumbnailRect = new ArrayList();
        this.animate = true;
        this.animStartCallback = SplitTaskShellTransitionRunner$animStartCallback$1.INSTANCE;
        this.animEndCallback = SplitTaskShellTransitionRunner$animEndCallback$1.INSTANCE;
    }

    private final void composeRecentsLaunchAnimator(AnimatorSet animatorSet, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3) {
        createRecentsWindowAnimator(animatorSet, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3);
        createSplitAuxiliarySurfacesAnimator$default(this, animatorSet, remoteAnimationTargetArr3, false, false, 12, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void composeRecentsSplitLaunchAnimator(TransitionInfo transitionInfo, final SurfaceControl.Transaction transaction, final Runnable runnable) {
        final z zVar = new z();
        zVar.f16619e = RemoteAnimationTargetCompat.wrapApps(transitionInfo, transaction, null);
        final RemoteAnimationTarget[] remoteAnimationTargetArrWrapNonApps = RemoteAnimationTargetCompat.wrapNonApps(transitionInfo, true, transaction, null);
        final RemoteAnimationTarget[] remoteAnimationTargetArrWrapNonApps2 = RemoteAnimationTargetCompat.wrapNonApps(transitionInfo, false, transaction, null);
        Object obj = zVar.f16619e;
        k.l(obj, "appTargets");
        zVar.f16619e = getSortedTargets((RemoteAnimationTarget[]) obj);
        InteractionJankMonitorWrapper.begin(getTargetView(), 49, "Enter form GroupedTaskView");
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.SplitTaskShellTransitionRunner.composeRecentsSplitLaunchAnimator.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this, "onAnimationEnd");
                Animator animator2 = this.sideLaunchAnimator;
                if (animator2 != null) {
                    animator2.cancel();
                }
                InteractionJankMonitorWrapper.end(49);
                runnable.run();
                this.getEndCallback().mo181invoke();
                this.animEndCallback.mo181invoke();
                this.getTargetView().setAlpha(1.0f);
                this.release((RemoteAnimationTarget[]) zVar.f16619e);
                this.release(remoteAnimationTargetArrWrapNonApps);
                this.release(remoteAnimationTargetArrWrapNonApps2);
                this.animStartCallback = SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1$onAnimationEnd$1.INSTANCE;
                this.animEndCallback = SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1$onAnimationEnd$2.INSTANCE;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                Object obj2 = zVar.f16619e;
                k.l(obj2, "appTargets");
                for (RemoteAnimationTarget remoteAnimationTarget : (RemoteAnimationTarget[]) obj2) {
                    if (remoteAnimationTarget != null) {
                        transaction.setAlpha(remoteAnimationTarget.leash, 0.0f);
                    }
                }
                transaction.apply();
                Animator animator2 = this.sideLaunchAnimator;
                if (animator2 != null) {
                    animator2.start();
                }
                this.animStartCallback.mo181invoke();
            }
        });
        if (this.animate) {
            composeRecentsLaunchAnimator(animatorSet, (RemoteAnimationTarget[]) zVar.f16619e, remoteAnimationTargetArrWrapNonApps, remoteAnimationTargetArrWrapNonApps2);
        }
        animatorSet.start();
    }

    private final void createRecentsWindowAnimator(AnimatorSet animatorSet, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3) {
        RemoteAnimationTarget[] remoteAnimationTargetArr4 = remoteAnimationTargetArr;
        RemoteAnimationTarget[] remoteAnimationTargetArr5 = remoteAnimationTargetArr2;
        if (remoteAnimationTargetArr4 != null) {
            int i6 = 1;
            char c3 = 0;
            if (!(remoteAnimationTargetArr4.length == 0)) {
                RemoteAnimationTargets remoteAnimationTargets = new RemoteAnimationTargets(remoteAnimationTargetArr4, remoteAnimationTargetArr5, remoteAnimationTargetArr3, 0);
                SurfaceTransactionApplier surfaceTransactionApplier = new SurfaceTransactionApplier(getTargetView());
                remoteAnimationTargets.addReleaseCheck(surfaceTransactionApplier);
                if ((!this.thumbnailRect.isEmpty()) && remoteAnimationTargetArr4.length > this.thumbnailRect.size()) {
                    LogTagBuildersKt.info(this, "invalid thumbnail rect size: " + this.thumbnailRect.size());
                    int length = remoteAnimationTargetArr4.length;
                    for (int size = this.thumbnailRect.size(); size < length; size++) {
                        List<Rect> list = this.thumbnailRect;
                        list.add(list.get(0));
                    }
                }
                int length2 = remoteAnimationTargetArr4.length;
                int i10 = 0;
                while (i10 < length2) {
                    RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr4[i10];
                    RemoteAnimationTarget[] remoteAnimationTargetArr6 = new RemoteAnimationTarget[i6];
                    remoteAnimationTargetArr6[c3] = remoteAnimationTarget;
                    RemoteAnimationTargets remoteAnimationTargets2 = new RemoteAnimationTargets(remoteAnimationTargetArr6, remoteAnimationTargetArr5, remoteAnimationTargetArr3, remoteAnimationTargets.getTargetMode());
                    int rotationDelta = getRotationDelta(remoteAnimationTarget);
                    TransitionUtils.Companion companion = TransitionUtils.Companion;
                    int i11 = i10;
                    RectF rectF = new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(companion, remoteAnimationTargetArr, rotationDelta, 0, false, 12, null));
                    TaskLaunchTransition taskLaunchTransition = TaskLaunchTransition.INSTANCE;
                    View targetView = getTargetView();
                    um.c progressCallback = getProgressCallback();
                    float f10 = this.initialWindowRadius;
                    RectF rectF2 = new RectF(this.thumbnailRect.get(i11));
                    Rect rect = remoteAnimationTarget.startBounds;
                    k.l(rect, "appTarget.startBounds");
                    RectF rectF3 = new RectF(rect);
                    Rect rect2 = remoteAnimationTarget.localBounds;
                    k.l(rect2, "appTarget.localBounds");
                    SurfaceTransactionApplier surfaceTransactionApplier2 = surfaceTransactionApplier;
                    animatorSet.play(taskLaunchTransition.createTaskLeashAnimator(targetView, progressCallback, f10, remoteAnimationTargets2, surfaceTransactionApplier2, rectF2, rectF3, new RectF(rect2), companion.getCroppedInset(remoteAnimationTarget, TaskSceneExtensionKt.getRectRatio(this.thumbnailRect.get(i11))), (AppTransitionParams.TransitionParams.FLAG_ALPHA & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0, (AppTransitionParams.TransitionParams.FLAG_ALPHA & 1024) != 0 ? 0 : rotationDelta, (AppTransitionParams.TransitionParams.FLAG_ALPHA & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? rectF3 : rectF));
                    i10 = i11 + 1;
                    remoteAnimationTargetArr4 = remoteAnimationTargetArr;
                    remoteAnimationTargetArr5 = remoteAnimationTargetArr2;
                    surfaceTransactionApplier = surfaceTransactionApplier2;
                    length2 = length2;
                    i6 = 1;
                    c3 = 0;
                }
                return;
            }
        }
        LogTagBuildersKt.warn(this, "no appTargets.");
    }

    private final void createSplitAuxiliarySurfacesAnimator(AnimatorSet animatorSet, RemoteAnimationTarget[] remoteAnimationTargetArr, final boolean z2, boolean z3) {
        if (remoteAnimationTargetArr != null) {
            int i6 = 1;
            if (remoteAnimationTargetArr.length == 0) {
                return;
            }
            final ArrayList<SurfaceControl> arrayList = new ArrayList();
            x0.f fVarO = zn.a.O(remoteAnimationTargetArr);
            while (fVarO.hasNext()) {
                RemoteAnimationTarget remoteAnimationTarget = (RemoteAnimationTarget) fVarO.next();
                SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                if (remoteAnimationTarget.windowType == 2034 && surfaceControl.isValid()) {
                    arrayList.add(surfaceControl);
                }
            }
            if (arrayList.isEmpty()) {
                return;
            }
            final SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            if (!z3) {
                for (SurfaceControl surfaceControl2 : arrayList) {
                    k.l(surfaceControl2, "leash");
                    surfaceTransaction.forSurface(surfaceControl2).setVisibility(z2);
                }
                surfaceTransaction.getTransaction().apply();
                surfaceTransaction.getTransaction().close();
                return;
            }
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.addUpdateListener(new r8.c(arrayList, surfaceTransaction, z2, i6));
            valueAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.SplitTaskShellTransitionRunner$createSplitAuxiliarySurfacesAnimator$lambda$5$$inlined$doOnStart$1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    k.m(animator, "animator");
                    if (z2) {
                        for (SurfaceControl surfaceControl3 : arrayList) {
                            SurfaceTransaction surfaceTransaction2 = surfaceTransaction;
                            k.l(surfaceControl3, "leash");
                            SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction2.forSurface(surfaceControl3);
                            surfacePropertiesForSurface.setLayer(Integer.MAX_VALUE);
                            surfacePropertiesForSurface.setAlpha(0.0f);
                            surfacePropertiesForSurface.setShow();
                        }
                        surfaceTransaction.getTransaction().apply();
                    }
                }
            });
            valueAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.SplitTaskShellTransitionRunner$createSplitAuxiliarySurfacesAnimator$lambda$5$$inlined$doOnEnd$1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animator");
                    if (z2) {
                        return;
                    }
                    for (SurfaceControl surfaceControl3 : arrayList) {
                        if (surfaceControl3.isValid()) {
                            surfaceTransaction.forSurface(surfaceControl3).setHide();
                        }
                    }
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    k.m(animator, "animator");
                }
            });
            valueAnimatorOfFloat.setDuration(100L);
            if (z2) {
                valueAnimatorOfFloat.setStartDelay(236L);
            }
            animatorSet.play(valueAnimatorOfFloat);
        }
    }

    public static /* synthetic */ void createSplitAuxiliarySurfacesAnimator$default(SplitTaskShellTransitionRunner splitTaskShellTransitionRunner, AnimatorSet animatorSet, RemoteAnimationTarget[] remoteAnimationTargetArr, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = true;
        }
        if ((i6 & 8) != 0) {
            z3 = true;
        }
        splitTaskShellTransitionRunner.createSplitAuxiliarySurfacesAnimator(animatorSet, remoteAnimationTargetArr, z2, z3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createSplitAuxiliarySurfacesAnimator$lambda$5$lambda$2(ArrayList arrayList, SurfaceTransaction surfaceTransaction, boolean z2, ValueAnimator valueAnimator) {
        k.m(arrayList, "$auxiliarySurfaces");
        k.m(surfaceTransaction, "$transaction");
        float animatedFraction = valueAnimator.getAnimatedFraction();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            SurfaceControl surfaceControl = (SurfaceControl) it.next();
            if (surfaceControl.isValid()) {
                surfaceTransaction.forSurface(surfaceControl).setAlpha(z2 ? animatedFraction : 1 - animatedFraction);
            }
        }
        surfaceTransaction.getTransaction().apply();
    }

    private final int getRotationDelta(RemoteAnimationTarget remoteAnimationTarget) {
        Display display = getTargetView().getContext().getDisplay();
        int displayRotation = remoteAnimationTarget.taskInfo.configuration.windowConfiguration.getDisplayRotation() - (display != null ? display.getRotation() : 0);
        return displayRotation < 0 ? displayRotation + 4 : displayRotation;
    }

    private final RemoteAnimationTarget[] getSortedTargets(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        boolean z2 = this.cellPosition == 0;
        char c3 = 2;
        RemoteAnimationTarget[] remoteAnimationTargetArr2 = (RemoteAnimationTarget[]) j.e1((Object[]) remoteAnimationTargetArr.clone(), 0, z2 ? 2 : 3);
        int length = remoteAnimationTargetArr.length;
        int i6 = 0;
        while (i6 < length) {
            RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr[i6];
            int stagePosition = remoteAnimationTarget.taskInfo.configuration.windowConfiguration.getStagePosition();
            LogTagBuildersKt.info(this, "appTarget taskId: " + remoteAnimationTarget.taskId + ", position: " + stagePosition);
            if (!z2) {
                int i10 = this.cellPosition;
                if (i10 == stagePosition) {
                    remoteAnimationTargetArr2[c3] = remoteAnimationTarget;
                }
                if (i10 != 24) {
                    if (i10 != 48) {
                        if (i10 != 72) {
                            if (i10 == 96) {
                                if (stagePosition == 8) {
                                    remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                                } else if (stagePosition == 16) {
                                    remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                                } else if (stagePosition == 48) {
                                    remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                                } else if (stagePosition == 72) {
                                    remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                                }
                            }
                        } else if (stagePosition == 16) {
                            remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                        } else if (stagePosition == 24) {
                            remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                        } else if (stagePosition == 32) {
                            remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                        } else if (stagePosition == 96) {
                            remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                        }
                    } else if (stagePosition == 8) {
                        remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                    } else if (stagePosition == 24) {
                        remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                    } else if (stagePosition == 64) {
                        remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                    } else if (stagePosition == 96) {
                        remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                    }
                } else if (stagePosition == 32) {
                    remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                } else if (stagePosition == 48) {
                    remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                } else if (stagePosition == 64) {
                    remoteAnimationTargetArr2[1] = remoteAnimationTarget;
                } else if (stagePosition == 72) {
                    remoteAnimationTargetArr2[0] = remoteAnimationTarget;
                }
            } else if (stagePosition == 8) {
                remoteAnimationTargetArr2[0] = remoteAnimationTarget;
            } else if (stagePosition == 16) {
                remoteAnimationTargetArr2[0] = remoteAnimationTarget;
            } else if (stagePosition == 32) {
                remoteAnimationTargetArr2[1] = remoteAnimationTarget;
            } else if (stagePosition == 64) {
                remoteAnimationTargetArr2[1] = remoteAnimationTarget;
            }
            i6++;
            c3 = 2;
        }
        if (z2 && getRotationDelta(remoteAnimationTargetArr[0]) == 3) {
            RemoteAnimationTarget remoteAnimationTarget2 = remoteAnimationTargetArr2[1];
            remoteAnimationTargetArr2[1] = remoteAnimationTargetArr2[0];
            remoteAnimationTargetArr2[0] = remoteAnimationTarget2;
        }
        return remoteAnimationTargetArr2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void release(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        if (remoteAnimationTargetArr != null) {
            for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr) {
                if (remoteAnimationTarget != null) {
                    if (remoteAnimationTarget.leash != null) {
                        remoteAnimationTarget.leash.release();
                    }
                    if (remoteAnimationTarget.startLeash != null) {
                        remoteAnimationTarget.startLeash.release();
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startAnimation$lambda$0(IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
        k.m(iRemoteTransitionFinishedCallback, "$finishCallback");
        try {
            iRemoteTransitionFinishedCallback.onTransitionFinished((WindowContainerTransaction) null, (SurfaceControl.Transaction) null);
        } catch (RemoteException e3) {
            throw new IllegalStateException(("Failed to call transition finished callback: " + e3.getMessage()).toString());
        }
    }

    public final um.a getEndCallback() {
        um.a aVar = this.endCallback;
        if (aVar != null) {
            return aVar;
        }
        k.Z("endCallback");
        throw null;
    }

    public final um.c getProgressCallback() {
        um.c cVar = this.progressCallback;
        if (cVar != null) {
            return cVar;
        }
        k.Z("progressCallback");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final View getTargetView() {
        View view = this.targetView;
        if (view != null) {
            return view;
        }
        k.Z("targetView");
        throw null;
    }

    public void mergeAnimation(IBinder iBinder, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, IBinder iBinder2, IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
        k.m(iBinder, "transition");
        k.m(transitionInfo, "info");
        k.m(transaction, "t");
        k.m(iBinder2, "mergeTarget");
        k.m(iRemoteTransitionFinishedCallback, "finishCallback");
        LogTagBuildersKt.info(this, "mergeAnimation");
    }

    public final void setCallbacks(um.a aVar, um.a aVar2) {
        k.m(aVar, "startCallback");
        k.m(aVar2, "endCallback");
        this.animStartCallback = aVar;
        this.animEndCallback = aVar2;
    }

    public final void setEndCallback(um.a aVar) {
        k.m(aVar, "<set-?>");
        this.endCallback = aVar;
    }

    public final void setInfo(ShellTransition.TaskInfo taskInfo) {
        k.m(taskInfo, "info");
        this.cellPosition = taskInfo.getCellPosition();
        setTargetView(taskInfo.getTargetView());
        this.animate = taskInfo.getAnimate();
        this.initialWindowRadius = taskInfo.getCornerRadius();
        setProgressCallback(taskInfo.getProgressCallback());
        this.thumbnailRect = taskInfo.getThumbnailRects();
        setEndCallback(taskInfo.getEndCallback());
        this.sideLaunchAnimator = taskInfo.getSideLaunchAnimator();
    }

    public final void setProgressCallback(um.c cVar) {
        k.m(cVar, "<set-?>");
        this.progressCallback = cVar;
    }

    public final void setTargetView(View view) {
        k.m(view, "<set-?>");
        this.targetView = view;
    }

    public void startAnimation(IBinder iBinder, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
        k.m(iBinder, "token");
        k.m(transitionInfo, "info");
        k.m(transaction, "t");
        k.m(iRemoteTransitionFinishedCallback, "finishCallback");
        LogTagBuildersKt.info(this, "split task startAnimation, animate: " + this.animate);
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getMain(), null, new C02291(transitionInfo, transaction, new a(iRemoteTransitionFinishedCallback, 1), null), 2, null);
    }
}
