package com.android.systemui.shared.recents.utilities;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Rect;
import android.os.Handler;
import android.support.v4.media.e;
import android.view.WindowManager;

/* JADX INFO: loaded from: classes.dex */
public class Utilities {
    private static final float TABLET_MIN_DPS = 600.0f;

    /* JADX WARN: Code duplicated, block: B:10:0x000c  */
    public static int calculateBackDispositionHints(int i6, int i10, boolean z2, boolean z3) {
        if (i10 == 0 || i10 == 1 || i10 == 2) {
            if (z2) {
                i6 |= 1;
            } else {
                i6 &= -2;
            }
        } else if (i10 == 3) {
            i6 &= -2;
        }
        int i11 = z2 ? i6 | 2 : i6 & (-3);
        return z3 ? i11 | 4 : i11 & (-5);
    }

    public static float clamp(float f10, float f11, float f12) {
        return Math.max(f11, Math.min(f12, f10));
    }

    public static float computeContrastBetweenColors(int i6, int i10) {
        float fRed = Color.red(i6) / 255.0f;
        float fGreen = Color.green(i6) / 255.0f;
        float fBlue = Color.blue(i6) / 255.0f;
        float fPow = fRed < 0.03928f ? fRed / 12.92f : (float) Math.pow((fRed + 0.055f) / 1.055f, 2.4000000953674316d);
        float fPow2 = ((fBlue < 0.03928f ? fBlue / 12.92f : (float) Math.pow((fBlue + 0.055f) / 1.055f, 2.4000000953674316d)) * 0.0722f) + ((fGreen < 0.03928f ? fGreen / 12.92f : (float) Math.pow((fGreen + 0.055f) / 1.055f, 2.4000000953674316d)) * 0.7152f) + (fPow * 0.2126f);
        float fRed2 = Color.red(i10) / 255.0f;
        float fGreen2 = Color.green(i10) / 255.0f;
        float fBlue2 = Color.blue(i10) / 255.0f;
        return Math.abs(e.f(fBlue2 < 0.03928f ? fBlue2 / 12.92f : (float) Math.pow((fBlue2 + 0.055f) / 1.055f, 2.4000000953674316d), 0.0722f, ((fGreen2 < 0.03928f ? fGreen2 / 12.92f : (float) Math.pow((fGreen2 + 0.055f) / 1.055f, 2.4000000953674316d)) * 0.7152f) + ((fRed2 < 0.03928f ? fRed2 / 12.92f : (float) Math.pow((fRed2 + 0.055f) / 1.055f, 2.4000000953674316d)) * 0.2126f), 0.05f) / (fPow2 + 0.05f));
    }

    public static float dpiFromPx(float f10, int i6) {
        return f10 / (i6 / 160.0f);
    }

    public static boolean isLargeScreen(Context context) {
        Rect bounds = ((WindowManager) context.getSystemService(WindowManager.class)).getCurrentWindowMetrics().getBounds();
        return dpiFromPx((float) Math.min(bounds.width(), bounds.height()), context.getResources().getConfiguration().densityDpi) >= TABLET_MIN_DPS;
    }

    public static boolean isRelativePercentDifferenceGreaterThan(float f10, float f11, float f12) {
        return Math.abs(f10 - f11) / Math.abs((f10 + f11) / 2.0f) > f12;
    }

    public static boolean isRotationAnimationCCW(int i6, int i10) {
        if (i6 == 0 && i10 == 1) {
            return false;
        }
        if (i6 == 0 && i10 == 2) {
            return true;
        }
        if (i6 == 0 && i10 == 3) {
            return true;
        }
        if (i6 == 1 && i10 == 0) {
            return true;
        }
        if (i6 == 1 && i10 == 2) {
            return false;
        }
        if (i6 == 1 && i10 == 3) {
            return true;
        }
        if (i6 == 2 && i10 == 0) {
            return true;
        }
        if (i6 == 2 && i10 == 1) {
            return true;
        }
        if (i6 == 2 && i10 == 3) {
            return false;
        }
        if (i6 == 3 && i10 == 0) {
            return false;
        }
        if (i6 == 3 && i10 == 1) {
            return true;
        }
        return i6 == 3 && i10 == 2;
    }

    public static void postAtFrontOfQueueAsynchronously(Handler handler, Runnable runnable) {
        handler.sendMessageAtFrontOfQueue(handler.obtainMessage().setCallback(runnable));
    }
}
