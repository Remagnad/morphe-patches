package com.samsung.app.honeyspace.edge.controller.traystate;

import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.database.ContentObserver;
import android.icu.text.SimpleDateFormat;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.PowerManager;
import android.os.SemSystemProperties;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import hk.a0;
import hk.y;
import java.util.Date;

/* JADX INFO: loaded from: classes2.dex */
public class TrayVisibilityController extends Handler implements TraySpecificModeController.OnSpecificModeListener {
    private static final boolean DEBUG = hi.a.P0();
    private static final int INVISIBLE = 1;
    private static final int MSG_TRAY_UPDATE_VISIBLE = 1;
    private static final int REASON_KEYGUARD = 2;
    private static final int REASON_NONE = 0;
    private static final int REASON_SCREEN_ON = 1;
    private static final int STATE_HIDE_MASK = 16776960;
    private static final int STATE_HIDE_MASK_ESSENTIAL = 13631232;
    private static final int STATE_INVISIBLE_BY_EDGE_POLICY = 65536;
    private static final int STATE_INVISIBLE_COVER_CLOSED = 262144;
    private static final int STATE_INVISIBLE_FACTORY_BINARY = 131072;
    private static final int STATE_INVISIBLE_FULL_STATE = 8192;
    private static final int STATE_INVISIBLE_IMMERSIVE_MODE = 1048576;
    private static final int STATE_INVISIBLE_KNOX_KEYGUARD = 1024;
    private static final int STATE_INVISIBLE_LANDSCAPE = 256;
    private static final int STATE_INVISIBLE_NOTIFICATION_EXPANDED = 2048;
    private static final int STATE_INVISIBLE_SERVICE_BOX_FULL_SCREEN = 524288;
    private static final int STATE_INVISIBLE_SHOW_SCREEN = 4194304;
    private static final int STATE_INVISIBLE_SIM_LOCK = 32768;
    private static final int STATE_INVISIBLE_SIP = 2097152;
    private static final int STATE_INVISIBLE_SPECIFIC_MODE = 4096;
    private static final int STATE_INVISIBLE_STATUS_BAR_EXPANDED = 512;
    private static final int STATE_INVISIBLE_USER_NOT_COMPLETE = 16384;
    private static final int STATE_KEYGUARD_BOUNCER = 5;
    private static final int STATE_KEYGUARD_HIDDEN = 4;
    private static final int STATE_KEYGUARD_HIDE_SCREEN_OFF = 3;
    private static final int STATE_KEYGUARD_MASK = 255;
    private static final int STATE_KEYGUARD_NONE = 1;
    private static final int STATE_KEYGUARD_SHOWING = 2;
    private static final int STATE_KEYGUARD_UNKNOWN = 0;
    private static final int STATE_SHOW_MASK = -16777216;
    private static final String TAG = "Edge.TrayVisibilityController";
    private static final int TRAY_INVISIBLE = 2;
    private static final int TRAY_VISIBLE = 1;
    private static final int UPDATABLE = 2;
    public static final long UPDATE_VISIBLE_DELAY = 300;
    private static final long UPDATE_VISIBLE_LONG_DELAY = 1000;
    private static final long UPDATE_VISIBLE_SHORT_DELAY = 50;
    private static final int VISIBLE = 0;
    private final Context mContext;
    private int mCurrentVisible;
    private final ContentObserver mHandleVisibleObserver;
    private int mHideMask;
    private final KeyguardManager mKeyguardManager;
    private KeyguardState mKeyguardState;
    private final OnTrayVisibilityListener mListener;
    private final jk.a mSemLockPatternUtils;
    private TraySpecificModeController mSpecificModeController;
    private int mState;
    private TrayVisibilityReceiver mTrayVisibilityReceiver;
    private UserPresentBroadcastReceiver mUserPresentReceiver;

    public static class KeyguardState {
        boolean bouncerShowing;
        boolean occluded;
        boolean showing;
        long timeStamp;

        public KeyguardState(boolean z2, boolean z3, boolean z9, long j10) {
            this.showing = z2;
            this.occluded = z3;
            this.bouncerShowing = z9;
            this.timeStamp = j10;
        }

        public void updateState(KeyguardState keyguardState) {
            this.showing = keyguardState.showing;
            this.occluded = keyguardState.occluded;
            this.bouncerShowing = keyguardState.bouncerShowing;
            this.timeStamp = keyguardState.timeStamp;
        }
    }

    public interface OnTrayVisibilityListener {
        void applySecurityPanel(boolean z2);

        void onKeyguardGone();

        void onNotifyUpdateTray();

        void onTrayVisible();
    }

    public class TrayVisibilityReceiver extends BroadcastReceiver {
        private static final int SERVICE_BOX_STATE_HIDE_FULL_SCREEN = 2;
        private static final int SERVICE_BOX_STATE_SHOW_FULL_SCREEN = 1;

        public /* synthetic */ TrayVisibilityReceiver(TrayVisibilityController trayVisibilityController, int i6) {
            this();
        }

        public IntentFilter getIntentFilter() {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("com.samsung.keyguard.KEYGUARD_STATE_UPDATE");
            intentFilter.addAction("com.samsung.keyguard.FACE_UNLOCK_STATE");
            intentFilter.addAction("com.samsung.systemui.statusbar.ANIMATING");
            intentFilter.addAction("com.samsung.systemui.statusbar.COLLAPSED");
            intentFilter.addAction("com.samsung.systemui.statusbar.EXPANDED");
            intentFilter.addAction("android.intent.action.PHONE_STATE");
            intentFilter.addAction("com.android.keyguard.servicebox.STATE_CHANGED");
            intentFilter.addAction("android.intent.action.SIM_STATE_CHANGED");
            intentFilter.addAction("com.samsung.internal.policy.impl.Keyguard.PCW_UNLOCKED");
            return intentFilter;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:41:0x0092  */
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            boolean z2;
            boolean z3;
            String action = intent.getAction();
            Log.i(TrayVisibilityController.TAG, "TrayVisibilityReceiver action :" + action);
            action.getClass();
            switch (action) {
                case "com.samsung.keyguard.FACE_UNLOCK_STATE":
                    if (TrayVisibilityController.this.isNeedToUpdateSecurityPanel(context, false)) {
                        TrayVisibilityController.this.mListener.applySecurityPanel(false);
                        break;
                    }
                    break;
                case "android.intent.action.PHONE_STATE":
                    if (TelephonyManager.EXTRA_STATE_RINGING.equals(intent.getStringExtra("state")) && TrayVisibilityController.this.mCurrentVisible != 2) {
                        TrayVisibilityController.this.mListener.onTrayVisible();
                        break;
                    }
                    break;
                case "com.samsung.systemui.statusbar.ANIMATING":
                    if (TrayVisibilityController.this.isStateFlag(1) && !hi.a.N0(TrayVisibilityController.this.mKeyguardManager)) {
                        TrayVisibilityController.this.setState(512, 512, true);
                        TrayVisibilityController.this.updateTrayVisibleDelayed(50L, 0);
                        break;
                    }
                    break;
                case "android.intent.action.SIM_STATE_CHANGED":
                    if (a0.f13847e) {
                        a0 a0VarA = a0.a(TrayVisibilityController.this.mContext);
                        a0VarA.getClass();
                        a0VarA.f13849a[intent.getIntExtra("slot", 0)] = intent.getStringExtra("ss");
                        TrayVisibilityController trayVisibilityController = TrayVisibilityController.this;
                        a0 a0VarA2 = a0.a(trayVisibilityController.mContext);
                        int i6 = 0;
                        while (true) {
                            if (i6 >= 2) {
                                a0VarA2.getClass();
                                z2 = false;
                            } else if (TextUtils.equals("LOCKED", a0VarA2.f13849a[i6])) {
                                z2 = true;
                            } else {
                                i6++;
                            }
                        }
                        trayVisibilityController.setState(32768, 32768, z2);
                        TrayVisibilityController.this.updateTrayVisible();
                    }
                    a0.a(TrayVisibilityController.this.mContext).b();
                    break;
                case "com.samsung.keyguard.KEYGUARD_STATE_UPDATE":
                    boolean booleanExtra = intent.getBooleanExtra("showing", false);
                    boolean booleanExtra2 = intent.getBooleanExtra("occluded", false);
                    boolean booleanExtra3 = intent.getBooleanExtra("bouncerShowing", false);
                    long longExtra = intent.getLongExtra("timeStamp", 0L);
                    a0.a(TrayVisibilityController.this.mContext).b();
                    TrayVisibilityController.this.updateKeyguardState(new KeyguardState(booleanExtra, booleanExtra2, booleanExtra3, longExtra));
                    a0 a0VarA3 = a0.a(TrayVisibilityController.this.mContext);
                    int i10 = 0;
                    while (true) {
                        if (i10 >= 2) {
                            a0VarA3.getClass();
                            z3 = false;
                        } else if (a0VarA3.f13851c[i10] != a0VarA3.f13850b[i10]) {
                            z3 = true;
                        } else {
                            i10++;
                        }
                    }
                    if (z3) {
                        TrayVisibilityController.this.updateTrayVisibleDelayed(50L, 0);
                    }
                    if (TrayVisibilityController.this.isNeedToUpdateSecurityPanel(context, booleanExtra)) {
                        TrayVisibilityController.this.mListener.applySecurityPanel(booleanExtra);
                    }
                    if (TrayVisibilityController.DEBUG) {
                        StringBuilder sb2 = new StringBuilder("ACTION_KEYGUARD_STATE_UPDATE : [showing:");
                        sb2.append(booleanExtra);
                        sb2.append("][occluded:");
                        sb2.append(booleanExtra2);
                        sb2.append("][bouncerShowing:");
                        sb2.append(booleanExtra3);
                        sb2.append("][timeStamp:");
                        sb2.append(longExtra);
                        sb2.append("]");
                        a0 a0VarA4 = a0.a(TrayVisibilityController.this.mContext);
                        StringBuilder sb3 = new StringBuilder("[Sim state : ");
                        for (int i11 = 0; i11 < 2; i11++) {
                            sb3.append(a0VarA4.f13850b[i11]);
                            sb3.append(" ");
                        }
                        a0VarA4.getClass();
                        sb3.append("][Prev Sim state : ");
                        for (int i12 = 0; i12 < 2; i12++) {
                            sb3.append(a0VarA4.f13851c[i12]);
                            sb3.append(" ");
                        }
                        sb3.append("][Sim state str: ");
                        for (int i13 = 0; i13 < 2; i13++) {
                            sb3.append(a0VarA4.f13849a[i13]);
                            sb3.append(" ");
                        }
                        sb3.append("]");
                        sb2.append(sb3.toString());
                        Log.i(TrayVisibilityController.TAG, sb2.toString());
                        break;
                    }
                    break;
                case "com.samsung.systemui.statusbar.COLLAPSED":
                    if (TrayVisibilityController.this.isStateFlag(512) || TrayVisibilityController.this.isStateFlag(2048)) {
                        TrayVisibilityController.this.setState(512, 512, false);
                        TrayVisibilityController.this.setState(2048, 2048, false);
                        TrayVisibilityController.this.updateTrayVisibleDelayed(50L, 0);
                        break;
                    }
                    break;
                case "com.android.keyguard.servicebox.STATE_CHANGED":
                    TrayVisibilityController.this.setState(524288, 524288, intent.getIntExtra("state", 2) == 1);
                    TrayVisibilityController.this.updateTrayVisible();
                    break;
                case "com.samsung.systemui.statusbar.EXPANDED":
                    if (hi.a.N0(TrayVisibilityController.this.mKeyguardManager) && TrayVisibilityController.e(TrayVisibilityController.this)) {
                        TrayVisibilityController.this.setState(2048, 2048, true);
                        TrayVisibilityController.this.updateTrayVisible();
                        break;
                    }
                    break;
                case "com.samsung.internal.policy.impl.Keyguard.PCW_UNLOCKED":
                    TrayVisibilityController.this.mListener.applySecurityPanel(false);
                    break;
            }
        }

        private TrayVisibilityReceiver() {
        }
    }

    public class UserPresentBroadcastReceiver extends BroadcastReceiver {
        public /* synthetic */ UserPresentBroadcastReceiver(TrayVisibilityController trayVisibilityController, int i6) {
            this();
        }

        public IntentFilter getIntentFilter() {
            return new IntentFilter("android.intent.action.USER_PRESENT");
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            Log.i(TrayVisibilityController.TAG, "UserPresentBroadcastReceiver : action = " + intent.getAction());
            if (intent.getAction().equals("android.intent.action.USER_PRESENT")) {
                TrayVisibilityController.this.setState(1, 255, true);
                TrayVisibilityController.this.setState(2048, 2048, false);
                TrayVisibilityController.this.updateTrayVisibleDelayed(300L, 0);
                TrayVisibilityController.this.mListener.onKeyguardGone();
            }
        }

        private UserPresentBroadcastReceiver() {
        }
    }

    public TrayVisibilityController(Context context, OnTrayVisibilityListener onTrayVisibilityListener) {
        super(Looper.getMainLooper());
        this.mState = 0;
        this.mCurrentVisible = 2;
        this.mHandleVisibleObserver = new ContentObserver(new Handler()) { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayVisibilityController.1
            @Override // android.database.ContentObserver
            public void onChange(boolean z2) {
                boolean z3 = Settings.Global.getInt(TrayVisibilityController.this.mContext.getContentResolver(), "edge_handle_visible_when_should_invisible", 0) == 1;
                i4.e.t("HandleVisibleObserver: onChange() ", z3, TrayVisibilityController.TAG);
                TrayVisibilityController.this.updateHideMask(z3);
                TrayVisibilityController.this.updateTrayVisible();
            }
        };
        this.mContext = context;
        this.mListener = onTrayVisibilityListener;
        this.mKeyguardManager = (KeyguardManager) context.getSystemService("keyguard");
        a0.a(context).b();
        this.mSemLockPatternUtils = new jk.a(context);
        if (this.mSpecificModeController == null) {
            TraySpecificModeController traySpecificModeController = new TraySpecificModeController(context, this);
            this.mSpecificModeController = traySpecificModeController;
            setState(4096, 4096, traySpecificModeController.getMode() != 0);
        }
        setState(2048, 2048, hi.a.k0(context));
        String str = xj.b.f25739a;
        setState(131072, 131072, "factory".equalsIgnoreCase(hi.a.o("ro.factory.factory_binary", "Unknown")));
        updateHideMask(Settings.Global.getInt(context.getContentResolver(), "edge_handle_visible_when_should_invisible", 0) == 1);
        registerUserPresentBroadcastReceiver();
        registerTrayVisibilityBroadcastReceiver();
        registerHandleHideOnlyEssentialObserver();
        ensureKeyguardState();
    }

    public static /* bridge */ /* synthetic */ boolean e(TrayVisibilityController trayVisibilityController) {
        return trayVisibilityController.equalsKeyguardStateFlag(2);
    }

    private void ensureKeyguardState() {
        int i6 = this.mState & 255;
        if (i6 == 0 || i6 == 2 || i6 == 4 || i6 == 5) {
            if (!((PowerManager) this.mContext.getSystemService("power")).isInteractive()) {
                setState(3, 255, true);
                return;
            }
            KeyguardState keyguardState = this.mKeyguardState;
            if (keyguardState != null && keyguardState.bouncerShowing) {
                setState(5, 255, true);
            } else if (!hi.a.N0(this.mKeyguardManager)) {
                setState(1, 255, true);
            } else {
                setVisibleByImmersiveMode(true);
                setState(2, 255, true);
            }
        }
    }

    private boolean equalsKeyguardStateFlag(int i6) {
        return (this.mState & 255) == i6;
    }

    private int getComputedTrayVisible(int i6) {
        if (a0.e() && a0.c()) {
            Log.i(TAG, "PermDisabled");
            return 2;
        }
        if (!hi.a.m0()) {
            Log.i(TAG, "user is not runnable");
            return 2;
        }
        if (a0.a(this.mContext).d()) {
            Log.i(TAG, "sim locked");
            return 2;
        }
        if (this.mSemLockPatternUtils.a(hi.a.J0())) {
            Log.i(TAG, "FmmLock is enabled");
            return 2;
        }
        if (!xj.b.f25740b || !ParserConstants.VALUE_TRUE.equals(SemSystemProperties.get("ril.domesticOtaStart"))) {
            return getTrayStateVisible(i6);
        }
        Log.i(TAG, "do not show tray in OTA mode");
        return 2;
    }

    private int getTrayStateVisible(int i6) {
        if ((i6 & 255) == 2) {
            i6 &= -65537;
        }
        if (((-16777216) & i6) != 0) {
            return 1;
        }
        if ((this.mHideMask & i6) != 0) {
            return 2;
        }
        if ((262144 & i6) != 0) {
            Log.i(TAG, "Cover closed");
            return 2;
        }
        int i10 = i6 & 255;
        android.support.v4.media.e.x("getComputedTrayVisible : keyguardState = ", i10, TAG);
        return (i10 == 3 || i10 == 4 || i10 == 5) ? 2 : 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isNeedToUpdateSecurityPanel(Context context, boolean z2) {
        KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService("keyguard");
        if (keyguardManager == null || !keyguardManager.isDeviceSecure()) {
            return false;
        }
        return (z2 && this.mSemLockPatternUtils.a(hi.a.J0())) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isStateFlag(int i6) {
        return (this.mState & i6) != 0;
    }

    private void notifyUpdateTray(int i6) {
        this.mCurrentVisible = i6;
        this.mListener.onNotifyUpdateTray();
    }

    private void registerHandleHideOnlyEssentialObserver() {
        this.mContext.getContentResolver().registerContentObserver(Settings.Global.getUriFor("edge_handle_visible_when_should_invisible"), false, this.mHandleVisibleObserver);
    }

    private void registerTrayVisibilityBroadcastReceiver() {
        if (this.mTrayVisibilityReceiver == null) {
            TrayVisibilityReceiver trayVisibilityReceiver = new TrayVisibilityReceiver(this, 0);
            this.mTrayVisibilityReceiver = trayVisibilityReceiver;
            this.mContext.registerReceiver(trayVisibilityReceiver, trayVisibilityReceiver.getIntentFilter(), 2);
        }
    }

    private void registerUserPresentBroadcastReceiver() {
        if (this.mUserPresentReceiver == null) {
            UserPresentBroadcastReceiver userPresentBroadcastReceiver = new UserPresentBroadcastReceiver(this, 0);
            this.mUserPresentReceiver = userPresentBroadcastReceiver;
            hi.a.S0(this.mContext, userPresentBroadcastReceiver, hi.a.p(), this.mUserPresentReceiver.getIntentFilter());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setState(int i6, int i10, boolean z2) {
        if (z2) {
            this.mState = i6 | ((~i10) & this.mState);
        } else {
            this.mState = (~i6) & this.mState;
        }
    }

    private void unRegisterHandleHideOnlyEssentialObserver() {
        this.mContext.getContentResolver().unregisterContentObserver(this.mHandleVisibleObserver);
    }

    private void unregisterTrayVisibilityBroadcastReceiver() {
        TrayVisibilityReceiver trayVisibilityReceiver = this.mTrayVisibilityReceiver;
        if (trayVisibilityReceiver != null) {
            this.mContext.unregisterReceiver(trayVisibilityReceiver);
            this.mTrayVisibilityReceiver = null;
        }
    }

    private void unregisterUserPresentBroadcastReceiver() {
        UserPresentBroadcastReceiver userPresentBroadcastReceiver = this.mUserPresentReceiver;
        if (userPresentBroadcastReceiver != null) {
            this.mContext.unregisterReceiver(userPresentBroadcastReceiver);
            this.mUserPresentReceiver = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateHideMask(boolean z2) {
        if (z2) {
            this.mHideMask = STATE_HIDE_MASK_ESSENTIAL;
        } else {
            this.mHideMask = STATE_HIDE_MASK;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateKeyguardState(KeyguardState keyguardState) {
        KeyguardState keyguardState2 = this.mKeyguardState;
        if (keyguardState2 == null) {
            this.mKeyguardState = keyguardState;
            if (keyguardState.bouncerShowing || !keyguardState.occluded) {
                updateTrayVisibleDelayed(50L, 0);
                return;
            }
            return;
        }
        boolean z2 = keyguardState2.bouncerShowing;
        keyguardState2.updateState(keyguardState);
        if (!equalsKeyguardStateFlag(3)) {
            setState(2, 255, this.mKeyguardState.showing);
        }
        KeyguardState keyguardState3 = this.mKeyguardState;
        if (keyguardState3.bouncerShowing == z2 && keyguardState3.occluded) {
            return;
        }
        updateTrayVisibleDelayed(50L, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTrayVisibleDelayed(long j10, int i6) {
        removeMessages(1);
        sendMessageDelayed(obtainMessage(1, 2, i6), j10);
    }

    public void applySecurityPanelView(boolean z2) {
        for (cl.d dVar : wk.a.e(this.mContext).j()) {
            if (z2 && dVar.f4651n) {
                dVar.a();
            } else {
                dVar.r();
            }
        }
    }

    public int getState() {
        return this.mState;
    }

    @Override // android.os.Handler
    public void handleMessage(Message message) {
        if (message.what != 1) {
            return;
        }
        int i6 = message.arg1;
        if (i6 == 0 || i6 == 1) {
            notifyUpdateTray(i6);
            return;
        }
        if (i6 == 2) {
            updateTrayVisible();
            if (this.mCurrentVisible != 2) {
                this.mListener.onTrayVisible();
            }
            if (message.arg2 == 2) {
                updateTrayVisibleDelayed(1000L, 0);
            }
        }
    }

    public boolean isKeyguardShowing() {
        return isStateFlag(2);
    }

    public boolean isKeyguardShowingState() {
        if (this.mKeyguardState != null) {
            Log.i(TAG, "isKeyguardShowingState showing");
            return this.mKeyguardState.showing;
        }
        Log.i(TAG, "isKeyguardShowingState() mKeyguardState is null..");
        return this.mKeyguardManager.semIsKeyguardShowingAndNotOccluded() || this.mKeyguardManager.isDeviceLocked();
    }

    public boolean isTrayVisible() {
        return this.mCurrentVisible == 1;
    }

    public void onConfigurationChanged(Configuration configuration) {
        setState(11008, 11008, false);
        onOrientationChanged(configuration);
    }

    public void onDestroy() {
        removeCallbacksAndMessages(null);
        TraySpecificModeController traySpecificModeController = this.mSpecificModeController;
        if (traySpecificModeController != null) {
            traySpecificModeController.onDestroy();
            this.mSpecificModeController = null;
        }
        unregisterUserPresentBroadcastReceiver();
        unregisterTrayVisibilityBroadcastReceiver();
        unRegisterHandleHideOnlyEssentialObserver();
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.TraySpecificModeController.OnSpecificModeListener
    public void onModeChanged(int i6) {
        android.support.v4.media.e.x("onModeChanged : mode = ", i6, TAG);
        setState(4096, 4096, i6 != 0);
        updateTrayVisible();
    }

    public void onNoteComponent() {
        if (equalsKeyguardStateFlag(1)) {
            updateTrayVisibleDelayed(300L, 0);
        } else {
            updateTrayVisibleDelayed(1000L, 2);
        }
    }

    public void onOrientationChanged(Configuration configuration) {
        if (!xj.a.f25723i) {
            setState(256, 256, configuration.orientation == 2);
        } else if (y.k(configuration)) {
            setState(256, 256, configuration.orientation == 2);
        } else {
            setState(256, 256, false);
        }
    }

    public void removeUpdateMessage() {
        removeMessages(1);
    }

    public void screenTurnedOn(boolean z2) {
        if (z2) {
            KeyguardState keyguardState = this.mKeyguardState;
            if (keyguardState == null || !keyguardState.showing) {
                this.mListener.applySecurityPanel(false);
            }
            setState(0, 255, true);
            updateTrayVisibleDelayed(0L, 1);
            return;
        }
        a0.a(this.mContext).b();
        setState(3, 255, true);
        setState(12032, 12032, false);
        updateTrayVisibleDelayed(0L, 1);
        TraySpecificModeController traySpecificModeController = this.mSpecificModeController;
        if (traySpecificModeController != null) {
            traySpecificModeController.screenTurnedOn(false);
        }
        if (isNeedToUpdateSecurityPanel(this.mContext, false)) {
            this.mListener.applySecurityPanel(true);
        }
    }

    public void setFullScreenType(boolean z2) {
        setState(8192, 8192, z2);
    }

    public void setUserComplete(boolean z2) {
        setState(16384, 16384, !z2);
    }

    public void setVisibleByCoverState(boolean z2) {
        setState(262144, 262144, !z2);
    }

    public void setVisibleByEdgePolicy(boolean z2) {
        setState(65536, 65536, !z2);
    }

    public void setVisibleByImmersiveMode(boolean z2) {
        if (z2 != isStateFlag(1048576)) {
            setState(1048576, 1048576, !z2);
        } else {
            setState(1048576, 1048576, !z2);
            updateTrayVisible();
        }
    }

    public void setVisibleByShowScreen(boolean z2) {
        setState(4194304, 4194304, !z2);
    }

    public void setVisibleBySip(boolean z2) {
        setState(2097152, 2097152, !z2);
    }

    public void updateRotationTrayVisible() {
        updateTrayVisible(false);
    }

    public void updateTrayVisible() {
        updateTrayVisible(true);
    }

    public void updateTrayVisible(boolean z2) {
        removeMessages(1);
        if (z2) {
            ensureKeyguardState();
        }
        int computedTrayVisible = getComputedTrayVisible(this.mState);
        StringBuilder sb2 = new StringBuilder("updateTrayVisible: State=");
        i4.e.u(sb2, this.mState, " visible=", computedTrayVisible, " mCurrentVisible=");
        sb2.append(this.mCurrentVisible);
        TraySpecificModeController traySpecificModeController = this.mSpecificModeController;
        if (traySpecificModeController != null) {
            int mode = traySpecificModeController.getMode();
            sb2.append(" specificMode=");
            sb2.append(Integer.toBinaryString(mode));
        }
        Log.i(TAG, sb2.toString());
        if (computedTrayVisible == 2) {
            Context context = this.mContext;
            String string = sb2.toString();
            SharedPreferences.Editor editorQ = hi.a.Q(context);
            editorQ.putString("tray_state", "\n\nTray state - " + new SimpleDateFormat("MM-dd HH:mm:ss.SSS").format(new Date()) + ParserConstants.NEW_LINE + string);
            editorQ.apply();
        }
        notifyUpdateTray(computedTrayVisible);
    }
}
