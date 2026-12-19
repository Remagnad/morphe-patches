package com.android.systemui.shared.system;

import android.os.Build;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.ArrayMap;
import android.util.Log;
import android.util.secutil.Slog;
import android.view.IRemoteAnimationFinishedCallback;
import android.view.IRemoteAnimationRunner;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.window.IRemoteTransition;
import android.window.IRemoteTransitionFinishedCallback;
import android.window.RemoteAnimationRunnerHelper;
import android.window.TransitionInfo;
import android.window.WindowContainerTransaction;
import com.android.wm.shell.util.CounterRotator;
import com.android.wm.shell.util.TransitionUtil;
import com.samsung.android.rune.CoreRune;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class RemoteAnimationRunnerCompat extends IRemoteAnimationRunner.Stub {
    private static final int MERGE_ANIM_CALLBACK = 1;
    public static final boolean ONE_UI_6_1;
    private static final String TAG = "RemoteAnimRunnerCompat";
    private static final int TRANSFER_ANIM_CALLBACK = 2;
    private static final HashMap<Integer, Runnable> sAnimCallbacks;
    private long mMergeDurationHint;

    /* JADX INFO: renamed from: com.android.systemui.shared.system.RemoteAnimationRunnerCompat$1, reason: invalid class name */
    public class AnonymousClass1 extends IRemoteTransition.Stub {
        final ArrayMap<IBinder, Runnable> mFinishRunnables = new ArrayMap<>();
        ArrayMap<SurfaceControl, SurfaceControl> mLeashMap = null;
        final /* synthetic */ IRemoteAnimationRunner val$runner;

        public AnonymousClass1(IRemoteAnimationRunner iRemoteAnimationRunner) {
            this.val$runner = iRemoteAnimationRunner;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ void lambda$startAnimation$0(CounterRotator counterRotator, CounterRotator counterRotator2, TransitionInfo transitionInfo, ArrayMap arrayMap, IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
            SurfaceControl.Transaction transaction = new SurfaceControl.Transaction();
            counterRotator.cleanUp(transaction);
            counterRotator2.cleanUp(transaction);
            transitionInfo.releaseAllSurfaces();
            arrayMap.clear();
            try {
                iRemoteTransitionFinishedCallback.onTransitionFinished((WindowContainerTransaction) null, transaction);
                transaction.close();
            } catch (RemoteException e3) {
                Log.e(RemoteAnimationRunnerCompat.TAG, "Failed to call app controlled animation finished callback", e3);
            }
        }

        public void mergeAnimation(IBinder iBinder, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, IBinder iBinder2, IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
            Runnable runnableRemove;
            if (RemoteAnimationRunnerCompat.ONE_UI_6_1) {
                if (RemoteAnimationRunnerHelper.mergeAnimation(iBinder, transitionInfo, transaction, iBinder2, iRemoteTransitionFinishedCallback, RemoteAnimationRunnerCompat.sAnimCallbacks, this.mLeashMap)) {
                    return;
                }
            } else if (CoreRune.FW_CUSTOM_SHELL_TRANSITION_MERGE && transitionInfo.canMergeAnimation() && RemoteAnimationRunnerCompat.sAnimCallbacks.get(1) != null) {
                for (int i6 = 0; i6 < transitionInfo.getChanges().size(); i6++) {
                    TransitionInfo.Change change = (TransitionInfo.Change) transitionInfo.getChanges().get(i6);
                    if (change.getParent() == null || (change.getFlags() & 2) == 0) {
                        transaction.show(change.getLeash());
                        transaction.setAlpha(change.getLeash(), 1.0f);
                    }
                }
                transaction.apply();
                transitionInfo.releaseAnimSurfaces();
                ((Runnable) RemoteAnimationRunnerCompat.sAnimCallbacks.get(1)).run();
                iRemoteTransitionFinishedCallback.onTransitionFinished((WindowContainerTransaction) null, (SurfaceControl.Transaction) null);
                return;
            }
            synchronized (this.mFinishRunnables) {
                runnableRemove = this.mFinishRunnables.remove(iBinder2);
            }
            transaction.close();
            transitionInfo.releaseAllSurfaces();
            if (runnableRemove == null) {
                return;
            }
            this.val$runner.onAnimationCancelled();
            runnableRemove.run();
        }

        /* JADX WARN: Code duplicated, block: B:110:0x02a4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        public void startAnimation(final IBinder iBinder, final TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, final IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
            TransitionInfo.Change change;
            float f10;
            CounterRotator counterRotator;
            final Runnable runnable;
            final ArrayMap<SurfaceControl, SurfaceControl> arrayMap = new ArrayMap<>();
            if (CoreRune.FW_CUSTOM_SHELL_TRANSITION_MERGE) {
                this.mLeashMap = arrayMap;
            }
            RemoteAnimationTarget[] remoteAnimationTargetArrWrapApps = RemoteAnimationTargetCompat.wrapApps(transitionInfo, transaction, arrayMap);
            int i6 = 1;
            RemoteAnimationTarget[] remoteAnimationTargetArrWrapNonApps = RemoteAnimationTargetCompat.wrapNonApps(transitionInfo, true, transaction, arrayMap);
            int size = 0;
            RemoteAnimationTarget[] remoteAnimationTargetArrWrapNonApps2 = RemoteAnimationTargetCompat.wrapNonApps(transitionInfo, false, transaction, arrayMap);
            int size2 = transitionInfo.getChanges().size() - 1;
            int i10 = 0;
            boolean z2 = false;
            int endRotation = 0;
            TransitionInfo.Change change2 = null;
            TransitionInfo.Change change3 = null;
            float fWidth = 0.0f;
            float fHeight = 0.0f;
            while (size2 >= 0) {
                TransitionInfo.Change change4 = (TransitionInfo.Change) transitionInfo.getChanges().get(size2);
                if (arrayMap.containsKey(change4.getLeash())) {
                    if (change4.getTaskInfo() != null && change4.getTaskInfo().getActivityType() == 2) {
                        if (change4.getMode() != i6 && change4.getMode() != 3) {
                            i6 = 0;
                        }
                        size = transitionInfo.getChanges().size() - size2;
                        i10 = i6;
                        change3 = change4;
                    } else if ((change4.getFlags() & 2) != 0) {
                        change2 = change4;
                    }
                    if (CoreRune.FW_CUSTOM_SHELL_TRANSITION_BUG_FIX && TransitionUtil.isHomeOrRecents(change4) && TransitionUtil.isClosingType(change4.getMode())) {
                        Slog.d(RemoteAnimationRunnerCompat.TAG, com.honeyspace.ui.common.parser.a.l(new StringBuilder("go to home from ty="), change4.getTaskInfo().getActivityType(), ". ignore isReturnToHome if set"));
                        z2 = true;
                    }
                    if (change4.getParent() == null && change4.getEndRotation() >= 0 && change4.getEndRotation() != change4.getStartRotation()) {
                        endRotation = change4.getEndRotation() - change4.getStartRotation();
                        fWidth = change4.getEndAbsBounds().width();
                        fHeight = change4.getEndAbsBounds().height();
                    }
                    size = size;
                }
                size2--;
                i6 = 1;
            }
            final CounterRotator counterRotator2 = new CounterRotator();
            CounterRotator counterRotator3 = new CounterRotator();
            if (change3 == null || endRotation == 0 || change3.getParent() == null) {
                counterRotator3 = counterRotator3;
                remoteAnimationTargetArrWrapApps = remoteAnimationTargetArrWrapApps;
                remoteAnimationTargetArrWrapNonApps2 = remoteAnimationTargetArrWrapNonApps2;
                change2 = change2;
                change = change3;
                f10 = 0.0f;
            } else {
                TransitionInfo.Change change5 = transitionInfo.getChange(change3.getParent());
                if (change5 != null) {
                    f10 = 0.0f;
                    change = change3;
                    counterRotator2.setup(transaction, change5.getLeash(), endRotation, fWidth, fHeight);
                } else {
                    change = change3;
                    f10 = 0.0f;
                    Log.e(RemoteAnimationRunnerCompat.TAG, "Malformed: " + change + " has parent=" + change.getParent() + " but it's not in info.");
                }
                if (counterRotator2.getSurface() != null) {
                    transaction.setLayer(counterRotator2.getSurface(), size);
                }
            }
            float f11 = f10;
            if (i10 == 0 || z2) {
                if (change != null) {
                    counterRotator2.addChild(transaction, arrayMap.get(change.getLeash()));
                }
                if (change2 != null && endRotation != 0 && change2.getParent() != null) {
                    TransitionInfo.Change change6 = transitionInfo.getChange(change2.getParent());
                    if (change6 != null) {
                        counterRotator3.setup(transaction, change6.getLeash(), endRotation, fWidth, fHeight);
                    } else {
                        Log.e(RemoteAnimationRunnerCompat.TAG, "Malformed: " + change2 + " has parent=" + change2.getParent() + " but it's not in info.");
                    }
                    if (counterRotator3.getSurface() != null) {
                        transaction.setLayer(counterRotator3.getSurface(), -1);
                        counterRotator = counterRotator3;
                        counterRotator.addChild(transaction, arrayMap.get(change2.getLeash()));
                    }
                }
                transaction.apply();
                final CounterRotator counterRotator4 = counterRotator;
                runnable = new Runnable() { // from class: com.android.systemui.shared.system.a
                    @Override // java.lang.Runnable
                    public final void run() {
                        RemoteAnimationRunnerCompat.AnonymousClass1.lambda$startAnimation$0(counterRotator2, counterRotator4, transitionInfo, arrayMap, iRemoteTransitionFinishedCallback);
                    }
                };
                synchronized (this.mFinishRunnables) {
                    this.mFinishRunnables.put(iBinder, runnable);
                }
                this.val$runner.onAnimationStart(0, remoteAnimationTargetArrWrapApps, remoteAnimationTargetArrWrapNonApps, remoteAnimationTargetArrWrapNonApps2, new IRemoteAnimationFinishedCallback() { // from class: com.android.systemui.shared.system.RemoteAnimationRunnerCompat.1.1
                    public IBinder asBinder() {
                        return null;
                    }

                    public void onAnimationFinished() {
                        synchronized (AnonymousClass1.this.mFinishRunnables) {
                            if (AnonymousClass1.this.mFinishRunnables.remove(iBinder) == null) {
                                return;
                            }
                            runnable.run();
                        }
                    }
                });
            }
            if (counterRotator2.getSurface() != null) {
                transaction.setLayer(counterRotator2.getSurface(), transitionInfo.getChanges().size() * 3);
            }
            for (int size3 = transitionInfo.getChanges().size() - 1; size3 >= 0; size3--) {
                TransitionInfo.Change change7 = (TransitionInfo.Change) transitionInfo.getChanges().get(size3);
                SurfaceControl surfaceControl = arrayMap.get(change7.getLeash());
                if (surfaceControl != null) {
                    int mode = ((TransitionInfo.Change) transitionInfo.getChanges().get(size3)).getMode();
                    if (TransitionInfo.isIndependent(change7, transitionInfo)) {
                        if (mode == 2 || mode == 4) {
                            transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() * 3) - size3);
                            counterRotator2.addChild(transaction, surfaceControl);
                        } else if (CoreRune.FW_CUSTOM_SHELL_TRANSITION_BUG_FIX && change7.getTaskInfo() != null && change7.getTaskInfo().getActivityType() == 2 && change2 == null) {
                            transaction.setAlpha(surfaceControl, f11);
                        }
                    }
                }
            }
            for (int length = remoteAnimationTargetArrWrapNonApps.length - 1; length >= 0; length--) {
                transaction.show(remoteAnimationTargetArrWrapNonApps[length].leash);
                transaction.setAlpha(remoteAnimationTargetArrWrapNonApps[length].leash, 1.0f);
            }
            counterRotator = counterRotator3;
            transaction.apply();
            final CounterRotator counterRotator5 = counterRotator;
            runnable = new Runnable() { // from class: com.android.systemui.shared.system.a
                @Override // java.lang.Runnable
                public final void run() {
                    RemoteAnimationRunnerCompat.AnonymousClass1.lambda$startAnimation$0(counterRotator2, counterRotator5, transitionInfo, arrayMap, iRemoteTransitionFinishedCallback);
                }
            };
            synchronized (this.mFinishRunnables) {
                this.mFinishRunnables.put(iBinder, runnable);
                this.val$runner.onAnimationStart(0, remoteAnimationTargetArrWrapApps, remoteAnimationTargetArrWrapNonApps, remoteAnimationTargetArrWrapNonApps2, new IRemoteAnimationFinishedCallback() { // from class: com.android.systemui.shared.system.RemoteAnimationRunnerCompat.1.1
                    public IBinder asBinder() {
                        return null;
                    }

                    public void onAnimationFinished() {
                        synchronized (AnonymousClass1.this.mFinishRunnables) {
                            if (AnonymousClass1.this.mFinishRunnables.remove(iBinder) == null) {
                                return;
                            }
                            runnable.run();
                        }
                    }
                });
            }
        }
    }

    static {
        ONE_UI_6_1 = Build.VERSION.SEM_PLATFORM_INT >= 150100;
        sAnimCallbacks = new HashMap<>();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$onAnimationStart$0(IRemoteAnimationFinishedCallback iRemoteAnimationFinishedCallback) {
        try {
            iRemoteAnimationFinishedCallback.onAnimationFinished();
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to call app controlled animation finished callback", e3);
        }
    }

    public static IRemoteTransition.Stub wrap(IRemoteAnimationRunner iRemoteAnimationRunner) {
        return new AnonymousClass1(iRemoteAnimationRunner);
    }

    public long getMergeDurationHint() {
        return this.mMergeDurationHint;
    }

    public Runnable getMergedCallback() {
        return sAnimCallbacks.get(1);
    }

    public final void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, IRemoteAnimationFinishedCallback iRemoteAnimationFinishedCallback) {
        onAnimationStart(i6, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, new c(2, iRemoteAnimationFinishedCallback));
    }

    public abstract void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, Runnable runnable);

    public void registerAnimationMergeCallback(Runnable runnable, long j10) {
        registerAnimationMergeCallback(runnable, null, j10);
    }

    public IRemoteTransition toRemoteTransition() {
        return wrap(this);
    }

    public void registerAnimationMergeCallback(Runnable runnable, Runnable runnable2, long j10) {
        this.mMergeDurationHint = j10;
        HashMap<Integer, Runnable> map = sAnimCallbacks;
        map.put(1, runnable);
        if (ONE_UI_6_1 && CoreRune.FW_CUSTOM_SHELL_TRANSITION_MERGE_TRANSFER) {
            map.put(2, runnable2);
        }
    }
}
