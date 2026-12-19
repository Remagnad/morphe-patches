package com.android.systemui.shared.rotation;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.app.ActivityManager;
import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.RemoteException;
import android.provider.Settings;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.IRotationWatcher;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManagerGlobal;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import com.android.internal.logging.UiEventLogger;
import com.android.internal.logging.UiEventLoggerImpl;
import com.android.internal.view.RotationPolicy;
import com.android.systemui.navigationbar.BasicRuneWrapper;
import com.android.systemui.navigationbar.store.SystemBarProxy;
import com.android.systemui.shared.recents.utilities.Utilities;
import com.android.systemui.shared.recents.utilities.ViewRippler;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.QuickStepContract;
import com.android.systemui.shared.system.TaskStackChangeListener;
import com.android.systemui.shared.system.TaskStackChangeListeners;
import java.io.PrintWriter;
import java.util.Optional;
import java.util.function.Consumer;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes.dex */
public class RotationButtonController {
    private static final int BUTTON_FADE_IN_OUT_DURATION_MS = 100;
    private static final Interpolator LINEAR_INTERPOLATOR = new LinearInterpolator();
    private static final int NAVBAR_HIDDEN_PENDING_ICON_TIMEOUT_MS = 20000;
    private static final int NUM_ACCEPTED_ROTATION_SUGGESTIONS_FOR_INTRODUCTION = 1;
    private static final int ROTATE_SUGGESTION_DISABLE_DELAY = 1000;
    private static final int ROTATE_SUGGESTION_VISIBLE_DELAY = 500;
    private static final String TAG = "RotationButtonController";
    private static final int UNKNOWN_ROTATION = -1;
    private final AccessibilityManager mAccessibilityManager;
    private SystemBarProxy mBarProxy;
    private final Runnable mCancelPendingRotationProposal;
    private final Context mContext;
    private final int mDarkIconColor;
    private boolean mDocked;
    private boolean mHomeRotationEnabled;
    private boolean mHoveringRotationSuggestion;
    private final int mIconCcwStart0ResId;
    private final int mIconCcwStart90ResId;
    private final int mIconCwStart0ResId;
    private final int mIconCwStart90ResId;
    private int mIconResId;
    private boolean mIsNavigationBarShowing;
    private boolean mIsRecentsAnimationRunning;
    private KeyguardManager mKeyguardManager;
    private int mLastRotationSuggestion;
    private final int mLightIconColor;
    private int mNavBarMode;
    private boolean mPendingRotationSuggestion;
    private final Runnable mRemoveRotationProposal;
    private Animator mRotateHideAnimator;
    private final Runnable mRotateSuggestionButtonShowRunnable;
    private RotationButton mRotationButton;
    private final Consumer<Boolean> mRotationLockCallback;
    private int mSamsungIconCCWStart0ResId;
    private int mSamsungIconCCWStart180ResId;
    private int mSamsungIconCCWStart90ResId;
    private int mSamsungIconCWStart0ResId;
    private int mSamsungIconCWStart180ResId;
    private int mSamsungIconCWStart90ResId;
    private int mSamsungRotateButtonResId;
    private boolean mSkipOverrideUserLockPrefsOnce;
    private int mStyleRes;
    private final TaskStackListenerImpl mTaskStackListener;
    private final Supplier<Integer> mWindowRotationProvider;
    private final Handler mMainThreadHandler = new Handler(Looper.getMainLooper());
    private final UiEventLogger mUiEventLogger = new UiEventLoggerImpl();
    private final ViewRippler mViewRippler = new ViewRippler();
    private boolean mListenersRegistered = false;
    private boolean mRotationWatcherRegistered = false;
    private int mBehavior = 1;
    private boolean mTaskBarVisible = false;
    private final BroadcastReceiver mDockedReceiver = new BroadcastReceiver() { // from class: com.android.systemui.shared.rotation.RotationButtonController.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            RotationButtonController.this.updateDockedState(intent);
        }
    };
    private final IRotationWatcher.Stub mRotationWatcher = new AnonymousClass2();
    private long mLastUnknownRotationProposedTick = 0;

    /* JADX INFO: renamed from: com.android.systemui.shared.rotation.RotationButtonController$2, reason: invalid class name */
    public class AnonymousClass2 extends IRotationWatcher.Stub {
        public AnonymousClass2() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onRotationChanged$0(int i6) {
            RotationButtonController.this.onRotationWatcherChanged(i6);
        }

        public void onRotationChanged(final int i6) {
            RotationButtonController.this.mMainThreadHandler.postAtFrontOfQueue(new Runnable() { // from class: com.android.systemui.shared.rotation.d
                @Override // java.lang.Runnable
                public final void run() {
                    this.f4900e.lambda$onRotationChanged$0(i6);
                }
            });
        }
    }

    public enum RotationButtonEvent implements UiEventLogger.UiEventEnum {
        ROTATION_SUGGESTION_SHOWN(206),
        ROTATION_SUGGESTION_ACCEPTED(207);

        private final int mId;

        RotationButtonEvent(int i6) {
            this.mId = i6;
        }

        public int getId() {
            return this.mId;
        }
    }

    public class TaskStackListenerImpl implements TaskStackChangeListener {
        public /* synthetic */ TaskStackListenerImpl(RotationButtonController rotationButtonController, int i6) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onActivityRequestedOrientationChanged$0(int i6, ActivityManager.RunningTaskInfo runningTaskInfo) {
            if (runningTaskInfo.id == i6) {
                RotationButtonController.this.setRotateSuggestionButtonState(false);
            }
        }

        @Override // com.android.systemui.shared.system.TaskStackChangeListener
        public void onActivityRequestedOrientationChanged(final int i6, int i10) {
            Optional.ofNullable(ActivityManagerWrapper.getInstance()).map(new com.android.systemui.plugins.omni.c(1)).ifPresent(new Consumer() { // from class: com.android.systemui.shared.rotation.e
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    this.f4902a.lambda$onActivityRequestedOrientationChanged$0(i6, (ActivityManager.RunningTaskInfo) obj);
                }
            });
        }

        @Override // com.android.systemui.shared.system.TaskStackChangeListener
        public void onTaskMovedToFront(int i6) {
            RotationButtonController.this.setRotateSuggestionButtonState(false);
        }

        @Override // com.android.systemui.shared.system.TaskStackChangeListener
        public void onTaskRemoved(int i6) {
            RotationButtonController.this.setRotateSuggestionButtonState(false);
        }

        @Override // com.android.systemui.shared.system.TaskStackChangeListener
        public void onTaskStackChanged() {
            RotationButtonController.this.setRotateSuggestionButtonState(false);
        }

        private TaskStackListenerImpl() {
        }
    }

    public RotationButtonController(Context context, int i6, int i10, int i11, int i12, int i13, int i14, Supplier<Integer> supplier) {
        final int i15 = 0;
        final int i16 = 1;
        this.mRemoveRotationProposal = new Runnable(this) { // from class: com.android.systemui.shared.rotation.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ RotationButtonController f4899h;

            {
                this.f4899h = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i17 = i15;
                RotationButtonController rotationButtonController = this.f4899h;
                switch (i17) {
                    case 0:
                        rotationButtonController.lambda$new$0();
                        break;
                    case 1:
                        rotationButtonController.lambda$new$1();
                        break;
                    default:
                        rotationButtonController.lambda$new$2();
                        break;
                }
            }
        };
        this.mCancelPendingRotationProposal = new Runnable(this) { // from class: com.android.systemui.shared.rotation.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ RotationButtonController f4899h;

            {
                this.f4899h = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i17 = i16;
                RotationButtonController rotationButtonController = this.f4899h;
                switch (i17) {
                    case 0:
                        rotationButtonController.lambda$new$0();
                        break;
                    case 1:
                        rotationButtonController.lambda$new$1();
                        break;
                    default:
                        rotationButtonController.lambda$new$2();
                        break;
                }
            }
        };
        final int i17 = 2;
        this.mRotateSuggestionButtonShowRunnable = new Runnable(this) { // from class: com.android.systemui.shared.rotation.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ RotationButtonController f4899h;

            {
                this.f4899h = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i18 = i17;
                RotationButtonController rotationButtonController = this.f4899h;
                switch (i18) {
                    case 0:
                        rotationButtonController.lambda$new$0();
                        break;
                    case 1:
                        rotationButtonController.lambda$new$1();
                        break;
                    default:
                        rotationButtonController.lambda$new$2();
                        break;
                }
            }
        };
        this.mRotationLockCallback = new com.android.systemui.shared.condition.d(i16, this);
        this.mContext = context;
        this.mLightIconColor = i6;
        this.mDarkIconColor = i10;
        this.mIconCcwStart0ResId = i11;
        this.mIconCcwStart90ResId = i12;
        this.mIconCwStart0ResId = i13;
        this.mIconCwStart90ResId = i14;
        this.mIconResId = i12;
        this.mAccessibilityManager = AccessibilityManager.getInstance(context);
        this.mTaskStackListener = new TaskStackListenerImpl(this, i15);
        this.mWindowRotationProvider = supplier;
        if (BasicRuneWrapper.NAVBAR_ENABLED) {
            this.mKeyguardManager = (KeyguardManager) getContext().getSystemService("keyguard");
        }
    }

    private int computeRotationProposalTimeout() {
        return this.mAccessibilityManager.getRecommendedTimeoutMillis(this.mHoveringRotationSuggestion ? 16000 : 5000, 4);
    }

    private int getRotateButtonStyle(int i6, int i10) {
        RotationUtil.Companion companion = RotationUtil.Companion;
        boolean zIsRotationCCW = companion.isRotationCCW(i6, i10);
        companion.setFloatingRotationButtonPosition(i6, i10);
        if (i6 == 0 || i6 == 2) {
            return zIsRotationCCW ? this.mSamsungIconCCWStart90ResId : this.mSamsungIconCWStart90ResId;
        }
        if (i10 == 0 || i10 == 2) {
            return zIsRotationCCW ? this.mSamsungIconCCWStart0ResId : this.mSamsungIconCWStart0ResId;
        }
        if (i6 == 1 && i10 == 3) {
            return this.mSamsungIconCWStart180ResId;
        }
        if (i6 == 3 && i10 == 1) {
            return this.mSamsungIconCCWStart180ResId;
        }
        return 0;
    }

    public static boolean hasDisable2RotateSuggestionFlag(int i6) {
        return (i6 & 16) != 0;
    }

    private void incrementNumAcceptedRotationSuggestionsIfNeeded() {
        ContentResolver contentResolver = this.mContext.getContentResolver();
        int i6 = Settings.Secure.getInt(contentResolver, "num_rotation_suggestions_accepted", 0);
        if (i6 < 1) {
            Settings.Secure.putInt(contentResolver, "num_rotation_suggestions_accepted", i6 + 1);
        }
    }

    private boolean isRotateSuggestionIntroduced() {
        return Settings.Secure.getInt(this.mContext.getContentResolver(), "num_rotation_suggestions_accepted", 0) >= 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$0() {
        setRotateSuggestionButtonState(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$1() {
        this.mPendingRotationSuggestion = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$2() {
        setRotateSuggestionButtonState(true, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$3(Boolean bool) {
        if (bool.booleanValue()) {
            resetUnknownRotationProposed();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onRotateSuggestionClick(View view) {
        if (BasicRuneWrapper.NAVBAR_ENABLED) {
            resetUnknownRotationProposed();
            this.mBarProxy.metricsAction(1287);
        }
        this.mUiEventLogger.log(RotationButtonEvent.ROTATION_SUGGESTION_ACCEPTED);
        incrementNumAcceptedRotationSuggestionsIfNeeded();
        setRotationLockedAtAngle(this.mLastRotationSuggestion);
        Log.i(TAG, "onRotateSuggestionClick() mLastRotationSuggestion=" + this.mLastRotationSuggestion);
        view.performHapticFeedback(1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean onRotateSuggestionHover(View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        this.mHoveringRotationSuggestion = actionMasked == 9 || actionMasked == 7;
        rescheduleRotationTimeout(true);
        return false;
    }

    private void onRotationSuggestionsDisabled() {
        setRotateSuggestionButtonState(false, true);
        this.mMainThreadHandler.removeCallbacks(this.mRemoveRotationProposal);
    }

    private void rescheduleRotationTimeout(boolean z2) {
        Animator animator;
        if (!z2 || (((animator = this.mRotateHideAnimator) == null || !animator.isRunning()) && this.mRotationButton.isVisible())) {
            this.mMainThreadHandler.removeCallbacks(this.mRemoveRotationProposal);
            this.mMainThreadHandler.postDelayed(this.mRemoveRotationProposal, computeRotationProposalTimeout());
        }
    }

    private boolean shouldOverrideUserLockPrefs(int i6) {
        if (!this.mSkipOverrideUserLockPrefsOnce) {
            return i6 == 0;
        }
        this.mSkipOverrideUserLockPrefsOnce = false;
        return false;
    }

    private void showAndLogRotationSuggestion() {
        if (BasicRuneWrapper.NAVBAR_ENABLED && this.mRotationButton.isVisible()) {
            this.mRotationButton.hide();
        }
        setRotateSuggestionButtonState(true);
        rescheduleRotationTimeout(false);
        this.mUiEventLogger.log(RotationButtonEvent.ROTATION_SUGGESTION_SHOWN);
        if (BasicRuneWrapper.NAVBAR_ENABLED) {
            resetUnknownRotationProposed();
            this.mBarProxy.metricsVisible(1288);
        }
    }

    private void showPendingRotationButtonIfNeeded() {
        if (canShowRotationButton() && this.mPendingRotationSuggestion) {
            showAndLogRotationSuggestion();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateDockedState(Intent intent) {
        if (intent == null) {
            return;
        }
        this.mDocked = intent.getIntExtra("android.intent.extra.DOCK_STATE", 0) != 0;
    }

    private void updateRotationButtonStateInOverview() {
        if (!this.mIsRecentsAnimationRunning || this.mHomeRotationEnabled) {
            return;
        }
        setRotateSuggestionButtonState(false, true);
    }

    public boolean canShowRotationButton() {
        return this.mIsNavigationBarShowing || this.mBehavior == 1 || QuickStepContract.isGesturalMode(this.mNavBarMode) || this.mTaskBarVisible;
    }

    public void dumpLogs(String str, PrintWriter printWriter) {
        printWriter.println(str + "RotationButtonController:");
        printWriter.println(String.format("%s\tmIsRecentsAnimationRunning=%b", str, Boolean.valueOf(this.mIsRecentsAnimationRunning)));
        printWriter.println(String.format("%s\tmHomeRotationEnabled=%b", str, Boolean.valueOf(this.mHomeRotationEnabled)));
        printWriter.println(String.format("%s\tmLastRotationSuggestion=%d", str, Integer.valueOf(this.mLastRotationSuggestion)));
        printWriter.println(String.format("%s\tmPendingRotationSuggestion=%b", str, Boolean.valueOf(this.mPendingRotationSuggestion)));
        printWriter.println(String.format("%s\tmHoveringRotationSuggestion=%b", str, Boolean.valueOf(this.mHoveringRotationSuggestion)));
        printWriter.println(String.format("%s\tmListenersRegistered=%b", str, Boolean.valueOf(this.mListenersRegistered)));
        printWriter.println(String.format("%s\tmIsNavigationBarShowing=%b", str, Boolean.valueOf(this.mIsNavigationBarShowing)));
        printWriter.println(String.format("%s\tmBehavior=%d", str, Integer.valueOf(this.mBehavior)));
        printWriter.println(String.format("%s\tmSkipOverrideUserLockPrefsOnce=%b", str, Boolean.valueOf(this.mSkipOverrideUserLockPrefsOnce)));
        printWriter.println(String.format("%s\tmLightIconColor=0x%s", str, Integer.toHexString(this.mLightIconColor)));
        printWriter.println(String.format("%s\tmDarkIconColor=0x%s", str, Integer.toHexString(this.mDarkIconColor)));
    }

    public Context getContext() {
        return BasicRuneWrapper.NAVBAR_ENABLED ? new ContextThemeWrapper(this.mContext.getApplicationContext(), this.mStyleRes) : this.mContext;
    }

    public int getDarkIconColor() {
        return this.mDarkIconColor;
    }

    public int getIconResId() {
        return this.mIconResId;
    }

    public int getLightIconColor() {
        return this.mLightIconColor;
    }

    public RotationButton getRotationButton() {
        return this.mRotationButton;
    }

    public void init() {
        registerListeners(true);
        if (this.mContext.getDisplay().getDisplayId() != 0) {
            onDisable2FlagChanged(16);
        }
    }

    public boolean isRotationLocked() {
        return BasicRuneWrapper.NAVBAR_ENABLED ? this.mBarProxy.isRotationLocked() : RotationPolicy.isRotationLocked(this.mContext);
    }

    public void onBehaviorChanged(int i6, int i10) {
        if (i6 == 0 && this.mBehavior != i10) {
            this.mBehavior = i10;
            showPendingRotationButtonIfNeeded();
        }
    }

    public void onDestroy() {
        unregisterListeners();
    }

    public void onDisable2FlagChanged(int i6) {
        if (hasDisable2RotateSuggestionFlag(i6)) {
            onRotationSuggestionsDisabled();
        }
    }

    public void onNavigationBarWindowVisibilityChange(boolean z2) {
        if (this.mIsNavigationBarShowing != z2) {
            this.mIsNavigationBarShowing = z2;
            showPendingRotationButtonIfNeeded();
        }
    }

    public void onNavigationModeChanged(int i6) {
        this.mNavBarMode = i6;
    }

    public void onRotationProposal(int i6, boolean z2) {
        int iIntValue = this.mWindowRotationProvider.get().intValue();
        if (this.mRotationButton.acceptRotationProposal()) {
            if (this.mHomeRotationEnabled || !this.mIsRecentsAnimationRunning) {
                boolean z3 = BasicRuneWrapper.NAVBAR_ENABLED;
                if (z3 && i6 == -1) {
                    this.mLastUnknownRotationProposedTick = System.currentTimeMillis();
                    setRotateSuggestionButtonState(false);
                    return;
                }
                if (!z2) {
                    setRotateSuggestionButtonState(false);
                    return;
                }
                if (i6 == iIntValue) {
                    if (z3) {
                        resetUnknownRotationProposed();
                        if (this.mPendingRotationSuggestion && !this.mRotationButton.isVisible()) {
                            this.mPendingRotationSuggestion = false;
                            this.mMainThreadHandler.removeCallbacks(this.mCancelPendingRotationProposal);
                        }
                    }
                    this.mMainThreadHandler.removeCallbacks(this.mRemoveRotationProposal);
                    setRotateSuggestionButtonState(false);
                    return;
                }
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (BasicRuneWrapper.NAVBAR_ENABLED) {
                    long j10 = this.mLastUnknownRotationProposedTick;
                    if (j10 != 0 && j10 + 1000 <= jCurrentTimeMillis) {
                        Log.d(TAG, "onRotationProposal rotation time over");
                        resetUnknownRotationProposed();
                        return;
                    }
                }
                Log.i(TAG, "onRotationProposal(rotation=" + i6 + ")");
                this.mLastRotationSuggestion = i6;
                boolean zIsRotationAnimationCCW = Utilities.isRotationAnimationCCW(iIntValue, i6);
                if (iIntValue == 0 || iIntValue == 2) {
                    this.mIconResId = zIsRotationAnimationCCW ? this.mIconCcwStart0ResId : this.mIconCwStart0ResId;
                } else {
                    this.mIconResId = zIsRotationAnimationCCW ? this.mIconCcwStart90ResId : this.mIconCwStart90ResId;
                }
                if (BasicRuneWrapper.NAVBAR_ENABLED) {
                    this.mIconResId = this.mSamsungRotateButtonResId;
                    this.mStyleRes = getRotateButtonStyle(iIntValue, i6);
                }
                this.mRotationButton.updateIcon(this.mLightIconColor, this.mDarkIconColor);
                if (canShowRotationButton()) {
                    showAndLogRotationSuggestion();
                    return;
                }
                if (BasicRuneWrapper.NAVBAR_ENABLED && this.mKeyguardManager.semIsKeyguardShowingAndNotOccluded()) {
                    Log.d(TAG, "Drop rotation suggestion proposal while keyguard is showing");
                    return;
                }
                this.mPendingRotationSuggestion = true;
                this.mMainThreadHandler.removeCallbacks(this.mCancelPendingRotationProposal);
                this.mMainThreadHandler.postDelayed(this.mCancelPendingRotationProposal, 20000L);
            }
        }
    }

    public void onRotationWatcherChanged(int i6) {
        if (this.mListenersRegistered) {
            boolean zIsRotationLocked = isRotationLocked();
            if (zIsRotationLocked || this.mRotationButton.isVisible()) {
                if (shouldOverrideUserLockPrefs(i6) && zIsRotationLocked && !this.mDocked && BasicRuneWrapper.NAVBAR_ENABLED && !this.mBarProxy.isTablet()) {
                    setRotationLockedAtAngle(i6);
                }
                setRotateSuggestionButtonState(false, true);
            }
        }
    }

    public void onTaskbarStateChange(boolean z2, boolean z3) {
        this.mTaskBarVisible = z2;
        if (getRotationButton() == null) {
            return;
        }
        getRotationButton().onTaskbarStateChanged(z2, z3);
    }

    public void registerListeners(boolean z2) {
        if (this.mListenersRegistered || getContext().getPackageManager().hasSystemFeature("android.hardware.type.pc")) {
            return;
        }
        this.mListenersRegistered = true;
        updateDockedState(this.mContext.registerReceiver(this.mDockedReceiver, new IntentFilter("android.intent.action.DOCK_EVENT")));
        if (z2) {
            try {
                WindowManagerGlobal.getWindowManagerService().watchRotation(this.mRotationWatcher, 0);
                this.mRotationWatcherRegistered = true;
            } catch (RemoteException e3) {
                Log.e(TAG, "RegisterListeners caught a RemoteException", e3);
                return;
            } catch (IllegalArgumentException e10) {
                this.mListenersRegistered = false;
                Log.w(TAG, "RegisterListeners for the display failed", e10);
            }
        }
        TaskStackChangeListeners.getInstance().registerTaskStackListener(this.mTaskStackListener);
        if (BasicRuneWrapper.NAVBAR_ENABLED) {
            this.mBarProxy.addCallback(this.mRotationLockCallback);
        }
    }

    public void resetUnknownRotationProposed() {
        this.mLastUnknownRotationProposedTick = 0L;
    }

    public void setDarkIntensity(float f10) {
        this.mRotationButton.setDarkIntensity(f10);
    }

    public void setDependencies(SystemBarProxy systemBarProxy, int i6, int i10, int i11, int i12, int i13, int i14, int i15) {
        this.mBarProxy = systemBarProxy;
        this.mSamsungRotateButtonResId = i6;
        this.mSamsungIconCWStart0ResId = i10;
        this.mSamsungIconCCWStart0ResId = i11;
        this.mSamsungIconCWStart90ResId = i12;
        this.mSamsungIconCCWStart90ResId = i13;
        this.mSamsungIconCWStart180ResId = i14;
        this.mSamsungIconCCWStart180ResId = i15;
    }

    public void setHomeRotationEnabled(boolean z2) {
        this.mHomeRotationEnabled = z2;
        updateRotationButtonStateInOverview();
    }

    public void setRecentsAnimationRunning(boolean z2) {
        this.mIsRecentsAnimationRunning = z2;
        updateRotationButtonStateInOverview();
    }

    public void setRotateSuggestionButtonState(boolean z2) {
        if (!BasicRuneWrapper.NAVBAR_ENABLED) {
            setRotateSuggestionButtonState(z2, false);
        } else if (z2) {
            this.mMainThreadHandler.postDelayed(this.mRotateSuggestionButtonShowRunnable, 500L);
        } else {
            this.mMainThreadHandler.removeCallbacks(this.mRotateSuggestionButtonShowRunnable);
            setRotateSuggestionButtonState(false, false);
        }
    }

    public void setRotationButton(RotationButton rotationButton, RotationButton.RotationButtonUpdatesCallback rotationButtonUpdatesCallback) {
        this.mRotationButton = rotationButton;
        rotationButton.setRotationButtonController(this);
        this.mRotationButton.setOnClickListener(new e2.a(4, this));
        this.mRotationButton.setOnHoverListener(new b(0, this));
        this.mRotationButton.setUpdatesCallback(rotationButtonUpdatesCallback);
    }

    public void setRotationLockedAtAngle(int i6) {
        RotationPolicy.setRotationLockAtAngle(this.mContext, isRotationLocked(), i6);
    }

    public void setSkipOverrideUserLockPrefsOnce() {
        this.mSkipOverrideUserLockPrefsOnce = !this.mIsRecentsAnimationRunning;
    }

    public void unregisterListeners() {
        if (this.mListenersRegistered) {
            this.mListenersRegistered = false;
            try {
                this.mContext.unregisterReceiver(this.mDockedReceiver);
            } catch (IllegalArgumentException e3) {
                Log.e(TAG, "Docked receiver already unregistered", e3);
            }
            if (this.mRotationWatcherRegistered) {
                try {
                    WindowManagerGlobal.getWindowManagerService().removeRotationWatcher(this.mRotationWatcher);
                } catch (RemoteException e10) {
                    Log.e(TAG, "UnregisterListeners caught a RemoteException", e10);
                    return;
                }
            }
            TaskStackChangeListeners.getInstance().unregisterTaskStackListener(this.mTaskStackListener);
            if (BasicRuneWrapper.NAVBAR_ENABLED) {
                this.mBarProxy.removeCallback(this.mRotationLockCallback);
            }
        }
    }

    public void setRotateSuggestionButtonState(boolean z2, boolean z3) {
        View currentView;
        Drawable imageDrawable;
        if (BasicRuneWrapper.NAVBAR_ENABLED && this.mRotationButton == null) {
            return;
        }
        if ((!z2 && !this.mRotationButton.isVisible()) || (currentView = this.mRotationButton.getCurrentView()) == null || (imageDrawable = this.mRotationButton.getImageDrawable()) == null) {
            return;
        }
        this.mPendingRotationSuggestion = false;
        this.mMainThreadHandler.removeCallbacks(this.mCancelPendingRotationProposal);
        if (z2) {
            Animator animator = this.mRotateHideAnimator;
            if (animator != null && animator.isRunning()) {
                this.mRotateHideAnimator.cancel();
            }
            this.mRotateHideAnimator = null;
            currentView.setAlpha(1.0f);
            if (imageDrawable instanceof AnimatedVectorDrawable) {
                AnimatedVectorDrawable animatedVectorDrawable = (AnimatedVectorDrawable) imageDrawable;
                animatedVectorDrawable.reset();
                animatedVectorDrawable.start();
            }
            if (!isRotateSuggestionIntroduced()) {
                this.mViewRippler.start(currentView);
            }
            this.mRotationButton.show();
            return;
        }
        this.mViewRippler.stop();
        if (z3) {
            Animator animator2 = this.mRotateHideAnimator;
            if (animator2 != null && animator2.isRunning()) {
                this.mRotateHideAnimator.pause();
            }
            this.mRotationButton.hide();
            return;
        }
        Animator animator3 = this.mRotateHideAnimator;
        if (animator3 == null || !animator3.isRunning()) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(currentView, "alpha", 0.0f);
            objectAnimatorOfFloat.setDuration(100L);
            objectAnimatorOfFloat.setInterpolator(LINEAR_INTERPOLATOR);
            objectAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.systemui.shared.rotation.RotationButtonController.3
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator4) {
                    RotationButtonController.this.mRotationButton.hide();
                }
            });
            this.mRotateHideAnimator = objectAnimatorOfFloat;
            objectAnimatorOfFloat.start();
        }
    }
}
