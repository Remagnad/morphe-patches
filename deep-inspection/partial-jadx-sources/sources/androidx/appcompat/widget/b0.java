package androidx.appcompat.widget;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.hardware.display.DisplayManager;
import android.transition.Transition;
import android.transition.TransitionInflater;
import android.transition.TransitionSet;
import android.util.AttributeSet;
import android.view.Display;
import android.view.KeyCharacterMap;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.PopupWindow;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends PopupWindow {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f960f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int[] f961g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f962a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Rect f963b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f964c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f965d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f966e;

    static {
        f960f = zl.b.I() >= 140500;
        f961g = new int[]{R.drawable.sesl_menu_popup_background, R.drawable.sesl_menu_popup_background_dark};
    }

    public b0(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        this.f963b = new Rect();
        x2 x2Var = new x2(context, context.obtainStyledAttributes(attributeSet, d.a.f8223s, i6, i10));
        boolean z2 = false;
        if (x2Var.l(2)) {
            c1.o.c(this, x2Var.a(2, false));
        }
        this.f962a = context;
        Transition transitionA = a(x2Var.i(3, 0));
        Transition transitionA2 = a(x2Var.i(4, 0));
        setEnterTransition(transitionA);
        setExitTransition(transitionA2);
        int i11 = x2Var.i(0, -1);
        boolean z3 = false;
        for (int i12 : f961g) {
            if (i12 == i11) {
                z3 = true;
            }
        }
        setBackgroundDrawable(x2Var.e(0));
        this.f966e = !z3;
        x2Var.n();
        if (!ViewConfiguration.get(context).hasPermanentMenuKey() && !KeyCharacterMap.deviceHasKey(4)) {
            z2 = true;
        }
        this.f964c = z2;
        this.f965d = this.f962a.getResources().getDimensionPixelSize(R.dimen.sesl_navigation_bar_height);
    }

    public final Transition a(int i6) {
        Transition transitionInflateTransition;
        if (i6 == 0 || i6 == 17760256 || (transitionInflateTransition = TransitionInflater.from(this.f962a).inflateTransition(i6)) == null) {
            return null;
        }
        if ((transitionInflateTransition instanceof TransitionSet) && ((TransitionSet) transitionInflateTransition).getTransitionCount() == 0) {
            return null;
        }
        return transitionInflateTransition;
    }

    public final void b(boolean z2) {
        Method methodC = k9.c.C(PopupWindow.class, "setAllowScrollingAnchorParent", Boolean.TYPE);
        if (methodC != null) {
            k9.c.m0(this, methodC, Boolean.valueOf(z2));
        }
    }

    @Override // android.widget.PopupWindow
    public final int getMaxAvailableHeight(View view, int i6, boolean z2) {
        Context context;
        DisplayManager displayManager;
        Display display;
        Activity activity;
        int i10;
        Rect rect = new Rect();
        int i11 = 0;
        if (z2) {
            Method methodC = k9.c.C(View.class, "getWindowDisplayFrame", Rect.class);
            if (methodC != null) {
                k9.c.m0(view, methodC, rect);
            }
            if (this.f964c && this.f962a.getResources().getConfiguration().orientation != 2) {
                rect.bottom -= this.f965d;
            }
        } else {
            view.getWindowVisibleDisplayFrame(rect);
        }
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        if (f960f && (context = this.f962a) != null && (displayManager = (DisplayManager) context.getSystemService("display")) != null && (display = displayManager.getDisplay(0)) != null && zl.b.N()) {
            Context baseContext = this.f962a;
            while (true) {
                if (!(baseContext instanceof ContextWrapper)) {
                    activity = null;
                    break;
                }
                if (baseContext instanceof Activity) {
                    activity = (Activity) baseContext;
                    break;
                }
                baseContext = ((ContextWrapper) baseContext).getBaseContext();
            }
            if (activity == null || !activity.isInMultiWindowMode()) {
                Point point = new Point();
                display.getRealSize(point);
                if (gi.k.V()) {
                    if (this.f962a.getResources().getConfiguration().orientation == 2) {
                        int i12 = point.y;
                        int i13 = point.x;
                        if (i12 > i13) {
                            i10 = i13 / 2;
                            i11 = i10;
                        } else {
                            i11 = i12 / 2;
                        }
                    }
                } else if (gi.k.W() && this.f962a.getResources().getConfiguration().orientation == 1) {
                    int i14 = point.y;
                    int i15 = point.x;
                    if (i14 > i15) {
                        i11 = i14 / 2;
                    } else {
                        i10 = i15 / 2;
                        i11 = i10;
                    }
                }
            }
        }
        int height = (((i11 == 0 || iArr[1] >= i11) ? rect.bottom : i11) - (c1.o.a(this) ? iArr[1] : view.getHeight() + iArr[1])) - i6;
        int i16 = iArr[1];
        if (i11 == 0 || i16 < i11) {
            i11 = rect.top;
        }
        int iMax = Math.max(height, (i16 - i11) + i6);
        if (getBackground() == null) {
            return iMax;
        }
        Drawable background = getBackground();
        Rect rect2 = this.f963b;
        background.getPadding(rect2);
        return iMax - (rect2.top + rect2.bottom);
    }

    @Override // android.widget.PopupWindow
    public final void setBackgroundDrawable(Drawable drawable) {
        this.f966e = true;
        super.setBackgroundDrawable(drawable);
    }

    @Override // android.widget.PopupWindow
    public final void showAsDropDown(View view, int i6, int i10) {
        super.showAsDropDown(view, i6, i10);
    }

    @Override // android.widget.PopupWindow
    public final void update(View view, int i6, int i10, int i11, int i12) {
        super.update(view, i6, i10, i11, i12);
    }

    @Override // android.widget.PopupWindow
    public final void showAsDropDown(View view, int i6, int i10, int i11) {
        super.showAsDropDown(view, i6, i10, i11);
    }
}
