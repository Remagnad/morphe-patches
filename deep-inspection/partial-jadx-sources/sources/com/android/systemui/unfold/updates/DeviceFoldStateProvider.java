package com.android.systemui.unfold.updates;

import android.content.Context;
import android.os.Handler;
import android.os.Trace;
import android.util.Log;
import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.dagger.UnfoldMain;
import com.android.systemui.unfold.updates.hinge.HingeAngleProvider;
import com.android.systemui.unfold.updates.screen.ScreenStatusProvider;
import com.android.systemui.unfold.util.CurrentActivityTypeProvider;
import com.android.systemui.unfold.util.UnfoldKeyguardVisibilityProvider;
import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import javax.inject.Inject;
import x0.a;

/* JADX INFO: loaded from: classes.dex */
public final class DeviceFoldStateProvider implements FoldStateProvider {
    private final CurrentActivityTypeProvider activityTypeProvider;
    private final Context context;
    private final FoldProvider foldProvider;
    private final FoldStateListener foldStateListener;
    private final int halfOpenedTimeoutMillis;
    private final Handler handler;
    private final HingeAngleListener hingeAngleListener;
    private final HingeAngleProvider hingeAngleProvider;
    private boolean isFolded;
    private boolean isScreenOn;
    private boolean isUnfoldHandled;
    private Integer lastFoldUpdate;
    private float lastHingeAngle;
    private float lastHingeAngleBeforeTransition;
    private final Executor mainExecutor;
    private final List<FoldStateProvider.FoldUpdatesListener> outputListeners;
    private final RotationChangeProvider rotationChangeProvider;
    private final RotationChangeProvider.RotationListener rotationListener;
    private final ScreenStatusListener screenListener;
    private final ScreenStatusProvider screenStatusProvider;
    private final Runnable timeoutRunnable;
    private final UnfoldKeyguardVisibilityProvider unfoldKeyguardVisibilityProvider;

    public final class FoldStateListener implements FoldProvider.FoldCallback {
        public FoldStateListener() {
        }

        @Override // com.android.systemui.unfold.updates.FoldProvider.FoldCallback
        public void onFoldUpdated(boolean z2) {
            DeviceFoldStateProvider.this.isFolded = z2;
            DeviceFoldStateProvider.this.lastHingeAngle = 0.0f;
            if (!z2) {
                DeviceFoldStateProvider deviceFoldStateProvider = DeviceFoldStateProvider.this;
                deviceFoldStateProvider.notifyFoldUpdate(0, deviceFoldStateProvider.lastHingeAngle);
                DeviceFoldStateProvider.this.rescheduleAbortAnimationTimeout();
                DeviceFoldStateProvider.this.hingeAngleProvider.start();
                return;
            }
            DeviceFoldStateProvider.this.hingeAngleProvider.stop();
            DeviceFoldStateProvider deviceFoldStateProvider2 = DeviceFoldStateProvider.this;
            deviceFoldStateProvider2.notifyFoldUpdate(4, deviceFoldStateProvider2.lastHingeAngle);
            DeviceFoldStateProvider.this.cancelTimeout();
            DeviceFoldStateProvider.this.isUnfoldHandled = false;
        }
    }

    public final class HingeAngleListener implements a {
        public HingeAngleListener() {
        }

        @Override // x0.a
        public /* bridge */ /* synthetic */ void accept(Object obj) {
            accept(((Number) obj).floatValue());
        }

        public void accept(float f10) {
            DeviceFoldStateProvider.this.onHingeAngle(f10);
        }
    }

    public final class ScreenStatusListener implements ScreenStatusProvider.ScreenListener {
        public ScreenStatusListener() {
        }

        @Override // com.android.systemui.unfold.updates.screen.ScreenStatusProvider.ScreenListener
        public void markScreenAsTurnedOn() {
            if (DeviceFoldStateProvider.this.isFolded) {
                return;
            }
            DeviceFoldStateProvider.this.isUnfoldHandled = true;
        }

        @Override // com.android.systemui.unfold.updates.screen.ScreenStatusProvider.ScreenListener
        public void onScreenTurnedOn() {
            if (DeviceFoldStateProvider.this.isFolded || DeviceFoldStateProvider.this.isUnfoldHandled) {
                return;
            }
            Iterator it = DeviceFoldStateProvider.this.outputListeners.iterator();
            while (it.hasNext()) {
                ((FoldStateProvider.FoldUpdatesListener) it.next()).onUnfoldedScreenAvailable();
            }
            DeviceFoldStateProvider.this.isUnfoldHandled = true;
        }

        @Override // com.android.systemui.unfold.updates.screen.ScreenStatusProvider.ScreenListener
        public void onScreenTurningOff() {
            DeviceFoldStateProvider.this.isScreenOn = false;
            DeviceFoldStateProvider.this.updateHingeAngleProviderState();
        }

        @Override // com.android.systemui.unfold.updates.screen.ScreenStatusProvider.ScreenListener
        public void onScreenTurningOn() {
            DeviceFoldStateProvider.this.isScreenOn = true;
            DeviceFoldStateProvider.this.updateHingeAngleProviderState();
        }
    }

    @Inject
    public DeviceFoldStateProvider(UnfoldTransitionConfig unfoldTransitionConfig, HingeAngleProvider hingeAngleProvider, ScreenStatusProvider screenStatusProvider, FoldProvider foldProvider, CurrentActivityTypeProvider currentActivityTypeProvider, UnfoldKeyguardVisibilityProvider unfoldKeyguardVisibilityProvider, RotationChangeProvider rotationChangeProvider, Context context, @UnfoldMain Executor executor, @UnfoldMain Handler handler) {
        k.m(unfoldTransitionConfig, FieldName.CONFIG);
        k.m(hingeAngleProvider, "hingeAngleProvider");
        k.m(screenStatusProvider, "screenStatusProvider");
        k.m(foldProvider, "foldProvider");
        k.m(currentActivityTypeProvider, "activityTypeProvider");
        k.m(unfoldKeyguardVisibilityProvider, "unfoldKeyguardVisibilityProvider");
        k.m(rotationChangeProvider, "rotationChangeProvider");
        k.m(context, "context");
        k.m(executor, "mainExecutor");
        k.m(handler, "handler");
        this.hingeAngleProvider = hingeAngleProvider;
        this.screenStatusProvider = screenStatusProvider;
        this.foldProvider = foldProvider;
        this.activityTypeProvider = currentActivityTypeProvider;
        this.unfoldKeyguardVisibilityProvider = unfoldKeyguardVisibilityProvider;
        this.rotationChangeProvider = rotationChangeProvider;
        this.context = context;
        this.mainExecutor = executor;
        this.handler = handler;
        this.outputListeners = new ArrayList();
        this.hingeAngleListener = new HingeAngleListener();
        this.screenListener = new ScreenStatusListener();
        this.foldStateListener = new FoldStateListener();
        this.timeoutRunnable = new Runnable() { // from class: com.android.systemui.unfold.updates.DeviceFoldStateProvider$timeoutRunnable$1
            @Override // java.lang.Runnable
            public final void run() {
                this.this$0.cancelAnimation();
            }
        };
        this.rotationListener = new RotationChangeProvider.RotationListener() { // from class: com.android.systemui.unfold.updates.DeviceFoldStateProvider$rotationListener$1
            @Override // com.android.systemui.unfold.updates.RotationChangeProvider.RotationListener
            public final void onRotationChanged(int i6) {
                if (this.this$0.isTransitionInProgress()) {
                    this.this$0.cancelAnimation();
                }
            }
        };
        this.halfOpenedTimeoutMillis = unfoldTransitionConfig.getHalfFoldedTimeoutMillis();
        this.isUnfoldHandled = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelAnimation() {
        notifyFoldUpdate(2, this.lastHingeAngle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelTimeout() {
        this.handler.removeCallbacks(this.timeoutRunnable);
    }

    private final Integer getClosingThreshold() {
        Boolean boolIsHomeActivity = this.activityTypeProvider.isHomeActivity();
        if (boolIsHomeActivity == null) {
            return null;
        }
        boolean zBooleanValue = boolIsHomeActivity.booleanValue();
        boolean zD = k.d(this.unfoldKeyguardVisibilityProvider.isKeyguardVisible(), Boolean.TRUE);
        if (DeviceFoldStateProviderKt.DEBUG) {
            Log.d("DeviceFoldProvider", "isHomeActivity=" + zBooleanValue + ", isOnKeyguard=" + zD);
        }
        return (zBooleanValue || zD) ? null : 60;
    }

    private static /* synthetic */ void getLastFoldUpdate$annotations() {
    }

    private final boolean isClosingThresholdMet(float f10) {
        Integer closingThreshold = getClosingThreshold();
        return closingThreshold == null || f10 < ((float) closingThreshold.intValue());
    }

    private final boolean isOnLargeScreen() {
        return this.context.getResources().getConfiguration().smallestScreenWidthDp > 600;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isTransitionInProgress() {
        Integer num = this.lastFoldUpdate;
        if (num != null && num.intValue() == 0) {
            return true;
        }
        Integer num2 = this.lastFoldUpdate;
        return num2 != null && num2.intValue() == 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void notifyFoldUpdate(int i6, float f10) {
        if (DeviceFoldStateProviderKt.DEBUG) {
            Log.d("DeviceFoldProvider", DeviceFoldStateProviderKt.name(i6));
        }
        boolean zIsTransitionInProgress = isTransitionInProgress();
        Iterator<T> it = this.outputListeners.iterator();
        while (it.hasNext()) {
            ((FoldStateProvider.FoldUpdatesListener) it.next()).onFoldUpdate(i6);
        }
        this.lastFoldUpdate = Integer.valueOf(i6);
        if (zIsTransitionInProgress != isTransitionInProgress()) {
            this.lastHingeAngleBeforeTransition = f10;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onHingeAngle(float f10) {
        Integer num;
        if (DeviceFoldStateProviderKt.DEBUG) {
            Log.d("DeviceFoldProvider", "Hinge angle: " + f10 + ", lastHingeAngle: " + this.lastHingeAngle + ", lastHingeAngleBeforeTransition: " + this.lastHingeAngleBeforeTransition);
        }
        Trace.setCounter("DeviceFoldStateProvider#onHingeAngle", (long) f10);
        boolean z2 = true;
        int i6 = f10 < this.lastHingeAngle ? 1 : 0;
        if (isTransitionInProgress() && ((num = this.lastFoldUpdate) == null || i6 != num.intValue())) {
            this.lastHingeAngleBeforeTransition = this.lastHingeAngle;
        }
        float f11 = this.lastHingeAngleBeforeTransition;
        int i10 = f10 < f11 ? 1 : 0;
        boolean z3 = Math.abs(f10 - f11) > 7.5f;
        boolean z9 = 180.0f - f10 < 15.0f;
        Integer num2 = this.lastFoldUpdate;
        if (num2 != null && num2.intValue() == i10) {
            z2 = false;
        }
        boolean z10 = this.isUnfoldHandled;
        boolean zIsOnLargeScreen = isOnLargeScreen();
        if (z3 && z2 && !z9 && z10 && isClosingThresholdMet(f10) && zIsOnLargeScreen) {
            notifyFoldUpdate(i10, this.lastHingeAngle);
        }
        if (isTransitionInProgress()) {
            if (z9) {
                notifyFoldUpdate(3, f10);
                cancelTimeout();
            } else {
                rescheduleAbortAnimationTimeout();
            }
        }
        this.lastHingeAngle = f10;
        Iterator<T> it = this.outputListeners.iterator();
        while (it.hasNext()) {
            ((FoldStateProvider.FoldUpdatesListener) it.next()).onHingeAngleUpdate(f10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void rescheduleAbortAnimationTimeout() {
        if (isTransitionInProgress()) {
            cancelTimeout();
        }
        this.handler.postDelayed(this.timeoutRunnable, this.halfOpenedTimeoutMillis);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateHingeAngleProviderState() {
        if (!this.isScreenOn || this.isFolded) {
            this.hingeAngleProvider.stop();
        } else {
            this.hingeAngleProvider.start();
        }
    }

    @Override // com.android.systemui.unfold.updates.FoldStateProvider
    public boolean isFinishedOpening() {
        Integer num;
        Integer num2;
        return !this.isFolded && (((num = this.lastFoldUpdate) != null && num.intValue() == 3) || ((num2 = this.lastFoldUpdate) != null && num2.intValue() == 2));
    }

    @Override // com.android.systemui.unfold.updates.FoldStateProvider
    public void start() {
        this.foldProvider.registerCallback(this.foldStateListener, this.mainExecutor);
        this.screenStatusProvider.addCallback(this.screenListener);
        this.hingeAngleProvider.addCallback(this.hingeAngleListener);
        this.rotationChangeProvider.addCallback(this.rotationListener);
        this.activityTypeProvider.init();
    }

    @Override // com.android.systemui.unfold.updates.FoldStateProvider
    public void stop() {
        this.screenStatusProvider.removeCallback(this.screenListener);
        this.foldProvider.unregisterCallback(this.foldStateListener);
        this.hingeAngleProvider.removeCallback(this.hingeAngleListener);
        this.hingeAngleProvider.stop();
        this.rotationChangeProvider.removeCallback(this.rotationListener);
        this.activityTypeProvider.uninit();
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(FoldStateProvider.FoldUpdatesListener foldUpdatesListener) {
        k.m(foldUpdatesListener, "listener");
        this.outputListeners.add(foldUpdatesListener);
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(FoldStateProvider.FoldUpdatesListener foldUpdatesListener) {
        k.m(foldUpdatesListener, "listener");
        this.outputListeners.remove(foldUpdatesListener);
    }
}
