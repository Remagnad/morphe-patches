package com.honeyspace.ui.honeypots.taskbar.presentation;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.media.AudioManager;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.Display;
import android.view.HapticFeedbackConstants;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.Button;
import android.widget.ImageView;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import com.android.systemui.shared.launcher.InputManagerCompat;
import com.android.systemui.shared.launcher.KeyEventCompat;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.common.widget.a;
import com.sec.android.app.launcher.R;
import gi.k;
import xd.m;

/* JADX INFO: loaded from: classes2.dex */
public final class NavigationBarKeyButtonView extends ImageView {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final /* synthetic */ int f7212s = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AudioManager f7213e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f7214h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f7215i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f7216j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f7217k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Runnable f7218l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TaskbarTips f7219m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TaskbarRecentTips f7220n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public VibratorUtil f7221o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public m f7222p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f7223q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final KeyButtonRipple f7224r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NavigationBarKeyButtonView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        Object systemService = context.getSystemService("audio");
        this.f7213e = systemService instanceof AudioManager ? (AudioManager) systemService : null;
        this.f7215i = -1;
        this.f7218l = new a(8, this);
        this.f7224r = new KeyButtonRipple(context, this, R.dimen.key_button_ripple_max_width);
    }

    public final void a(int i6, int i10, int i11, long j10) {
        KeyEvent keyEvent = new KeyEvent(this.f7216j, j10, i6, i11, (i10 & 128) != 0 ? 1 : 0, 0, -1, 0, i10 | 8 | 64, 257);
        Display display = getContext().getDisplay();
        int displayId = display != null ? display.getDisplayId() : 0;
        if (displayId != -1) {
            KeyEventCompat.setDisplayId(keyEvent, displayId);
        }
        InputManagerCompat.injectInputEvent(keyEvent, 0);
    }

    public final void b(int i6, Drawable drawable, int i10, int i11, TaskbarTips taskbarTips, TaskbarRecentTips taskbarRecentTips, VibratorUtil vibratorUtil, m mVar) {
        this.f7214h = i6;
        this.f7215i = i10;
        setTaskbarTips(taskbarTips);
        setTaskbarRecentTips(taskbarRecentTips);
        setVibratorUtil(vibratorUtil);
        setTaskbarNavButtonController(mVar);
        if (i11 != 0) {
            setContentDescription(getContext().getResources().getString(i11));
        }
        if (drawable != null) {
            setImageDrawable(drawable);
        }
    }

    @Override // android.widget.ImageView, android.view.View
    public CharSequence getAccessibilityClassName() {
        return Button.class.getName();
    }

    public final AudioManager getAudioManager() {
        return this.f7213e;
    }

    public final int getButtonType() {
        return this.f7214h;
    }

    public final Runnable getCheckLongPress() {
        return this.f7218l;
    }

    public final long getDownTime() {
        return this.f7216j;
    }

    public final int getKeyCode() {
        return this.f7215i;
    }

    public final boolean getLongClicked() {
        return this.f7217k;
    }

    public final m getTaskbarNavButtonController() {
        m mVar = this.f7222p;
        if (mVar != null) {
            return mVar;
        }
        k.Z("taskbarNavButtonController");
        throw null;
    }

    public final TaskbarRecentTips getTaskbarRecentTips() {
        TaskbarRecentTips taskbarRecentTips = this.f7220n;
        if (taskbarRecentTips != null) {
            return taskbarRecentTips;
        }
        k.Z("taskbarRecentTips");
        throw null;
    }

    public final TaskbarTips getTaskbarTips() {
        TaskbarTips taskbarTips = this.f7219m;
        if (taskbarTips != null) {
            return taskbarTips;
        }
        k.Z("taskbarTips");
        throw null;
    }

    public final VibratorUtil getVibratorUtil() {
        VibratorUtil vibratorUtil = this.f7221o;
        if (vibratorUtil != null) {
            return vibratorUtil;
        }
        k.Z("vibratorUtil");
        throw null;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "ev");
        boolean z2 = this.f7223q;
        int action = motionEvent.getAction();
        AudioManager audioManager = this.f7213e;
        if (action == 0) {
            this.f7216j = SystemClock.uptimeMillis();
            setPressed(true);
            this.f7217k = false;
            if (this.f7215i != 0) {
                if (!z2 && getVibratorUtil().isSupportDCMotorHaptic()) {
                    VibratorUtil.performHapticFeedback$default(getVibratorUtil(), this, 0, 2, null);
                }
                a(0, 0, this.f7215i, this.f7216j);
            } else if (!z2) {
                if (getVibratorUtil().isSupportDCMotorHaptic()) {
                    VibratorUtil.performHapticFeedback$default(getVibratorUtil(), this, 0, 2, null);
                } else {
                    performHapticFeedback(HapticFeedbackConstants.semGetVibrationIndex(1));
                }
            }
            if (!z2 && audioManager != null) {
                audioManager.playSoundEffect(102);
            }
            getHandler().removeCallbacks(this.f7218l);
            getHandler().postDelayed(this.f7218l, ViewConfiguration.getLongPressTimeout());
        } else if (action == 1) {
            boolean z3 = isPressed() && !this.f7217k;
            setPressed(false);
            if (z2 && z3) {
                if (getVibratorUtil().isSupportDCMotorHaptic()) {
                    VibratorUtil.performHapticFeedback$default(getVibratorUtil(), this, 0, 2, null);
                } else {
                    performHapticFeedback(HapticFeedbackConstants.semGetVibrationIndex(1));
                }
                if (audioManager != null) {
                    audioManager.playSoundEffect(102);
                }
            }
            int i6 = this.f7215i;
            if (i6 != 0) {
                if (z3) {
                    a(1, 0, i6, SystemClock.uptimeMillis());
                    sendAccessibilityEvent(1);
                    getTaskbarTips().hide();
                    getTaskbarRecentTips().hide();
                } else {
                    a(1, 32, i6, SystemClock.uptimeMillis());
                }
            } else if (z3) {
                sendAccessibilityEvent(1);
                getTaskbarNavButtonController().a(this.f7214h);
                getTaskbarTips().hide();
                getTaskbarRecentTips().hide();
            }
            getHandler().removeCallbacks(this.f7218l);
        } else if (action == 3) {
            setPressed(false);
            int i10 = this.f7215i;
            if (i10 != 0) {
                a(1, 32, i10, SystemClock.uptimeMillis());
            }
            getHandler().removeCallbacks(this.f7218l);
        }
        return true;
    }

    public final void setButtonType(int i6) {
        this.f7214h = i6;
    }

    public final void setCheckLongPress(Runnable runnable) {
        k.m(runnable, "<set-?>");
        this.f7218l = runnable;
    }

    public final void setDownTime(long j10) {
        this.f7216j = j10;
    }

    public final void setGesture(boolean z2) {
        this.f7223q = z2;
    }

    public final void setKeyCode(int i6) {
        this.f7215i = i6;
    }

    public final void setLongClicked(boolean z2) {
        this.f7217k = z2;
    }

    @Override // android.view.View
    public void setPressed(boolean z2) {
        if (z2 && (getParent() instanceof View)) {
            Object parent = getParent();
            k.k(parent, "null cannot be cast to non-null type android.view.View");
            if (((View) parent).isPressed()) {
                return;
            }
        }
        super.setPressed(z2);
    }

    public final void setRipple(boolean z2) {
        KeyButtonRipple.Type type = z2 ? KeyButtonRipple.Type.ROUNDED_RECT : KeyButtonRipple.Type.OVAL;
        KeyButtonRipple keyButtonRipple = this.f7224r;
        keyButtonRipple.setType(type);
        setBackground(keyButtonRipple);
    }

    public final void setTaskbarNavButtonController(m mVar) {
        k.m(mVar, "<set-?>");
        this.f7222p = mVar;
    }

    public final void setTaskbarRecentTips(TaskbarRecentTips taskbarRecentTips) {
        k.m(taskbarRecentTips, "<set-?>");
        this.f7220n = taskbarRecentTips;
    }

    public final void setTaskbarTips(TaskbarTips taskbarTips) {
        k.m(taskbarTips, "<set-?>");
        this.f7219m = taskbarTips;
    }

    public final void setVibratorUtil(VibratorUtil vibratorUtil) {
        k.m(vibratorUtil, "<set-?>");
        this.f7221o = vibratorUtil;
    }
}
