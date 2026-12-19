package androidx.picker.widget;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeProvider;
import android.widget.Button;
import android.widget.LinearLayout;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class q1 extends AccessibilityNodeProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f2696e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Rect f2697a = new Rect();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f2698b = new int[2];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2699c = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ t1 f2700d;

    public q1(t1 t1Var) {
        this.f2700d = t1Var;
    }

    public static void f(Rect rect, float f10) {
        if (f10 != 1.0f) {
            rect.left = (int) ((rect.left * f10) + 0.5f);
            rect.top = (int) ((rect.top * f10) + 0.5f);
            rect.right = (int) ((rect.right * f10) + 0.5f);
            rect.bottom = (int) ((rect.bottom * f10) + 0.5f);
        }
    }

    public final AccessibilityNodeInfo a(int i6, int i10, int i11, int i12, int i13, String str) {
        AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain();
        accessibilityNodeInfoObtain.setClassName(Button.class.getName());
        t1 t1Var = this.f2700d;
        accessibilityNodeInfoObtain.setPackageName(t1Var.f2661a.getPackageName());
        accessibilityNodeInfoObtain.setSource((SeslSpinningDatePickerSpinner) t1Var.f2662b, i6);
        accessibilityNodeInfoObtain.setParent((SeslSpinningDatePickerSpinner) t1Var.f2662b);
        accessibilityNodeInfoObtain.setText(str);
        accessibilityNodeInfoObtain.setClickable(true);
        accessibilityNodeInfoObtain.setLongClickable(true);
        accessibilityNodeInfoObtain.setEnabled(((SeslSpinningDatePickerSpinner) t1Var.f2662b).isEnabled());
        Rect rect = this.f2697a;
        rect.set(i10, i11, i12, i13);
        SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) t1Var.f2662b;
        seslSpinningDatePickerSpinner.getClass();
        accessibilityNodeInfoObtain.setVisibleToUser(zn.a.N(rect, seslSpinningDatePickerSpinner));
        accessibilityNodeInfoObtain.setBoundsInParent(rect);
        SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner2 = (SeslSpinningDatePickerSpinner) t1Var.f2662b;
        int[] iArr = this.f2698b;
        seslSpinningDatePickerSpinner2.getLocationOnScreen(iArr);
        rect.offset(iArr[0], iArr[1]);
        accessibilityNodeInfoObtain.setBoundsInScreen(rect);
        if (this.f2699c != i6) {
            accessibilityNodeInfoObtain.addAction(64);
        } else {
            accessibilityNodeInfoObtain.addAction(128);
        }
        if (((SeslSpinningDatePickerSpinner) t1Var.f2662b).isEnabled()) {
            accessibilityNodeInfoObtain.addAction(16);
        }
        return accessibilityNodeInfoObtain;
    }

    public final void b(int i6, String str, ArrayList arrayList) {
        if (i6 == 1) {
            String strD = d();
            if (TextUtils.isEmpty(strD) || !strD.toLowerCase().contains(str)) {
                return;
            }
            arrayList.add(createAccessibilityNodeInfo(1));
            return;
        }
        if (i6 == 2) {
            String strC = c();
            if (TextUtils.isEmpty(strC) || !strC.toLowerCase().contains(str)) {
                return;
            }
            arrayList.add(createAccessibilityNodeInfo(2));
            return;
        }
        if (i6 != 3) {
            return;
        }
        String strE = e();
        if (TextUtils.isEmpty(strE) || !strE.toLowerCase().contains(str)) {
            return;
        }
        arrayList.add(createAccessibilityNodeInfo(3));
    }

    public final String c() {
        t1 t1Var = this.f2700d;
        Calendar calendar = (Calendar) t1Var.f2741m.clone();
        t1Var.getClass();
        if (calendar.compareTo(t1Var.f2739l) > 0) {
            return null;
        }
        t1Var.getClass();
        StringBuilder sb2 = new StringBuilder();
        sb2.append(t1Var.k(calendar));
        sb2.append(", ");
        return com.honeyspace.ui.common.parser.a.m(sb2, t1Var.f2722c, ", ");
    }

    @Override // android.view.accessibility.AccessibilityNodeProvider
    public final AccessibilityNodeInfo createAccessibilityNodeInfo(int i6) {
        t1 t1Var = this.f2700d;
        int left = ((SeslSpinningDatePickerSpinner) t1Var.f2662b).getLeft();
        LinearLayout linearLayout = t1Var.f2662b;
        int right = ((SeslSpinningDatePickerSpinner) linearLayout).getRight();
        int top = ((SeslSpinningDatePickerSpinner) linearLayout).getTop();
        int bottom = ((SeslSpinningDatePickerSpinner) linearLayout).getBottom();
        int scrollX = ((SeslSpinningDatePickerSpinner) linearLayout).getScrollX();
        int scrollY = ((SeslSpinningDatePickerSpinner) linearLayout).getScrollY();
        if (t1Var.T != -1 || t1Var.P != Integer.MIN_VALUE) {
            Context context = t1Var.f2661a;
            int[] iArr = this.f2698b;
            Rect rect = this.f2697a;
            if (i6 == -1) {
                int i10 = (right - left) + scrollX;
                int i11 = (bottom - top) + scrollY;
                AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain();
                accessibilityNodeInfoObtain.setClassName(SeslSpinningDatePickerSpinner.class.getName());
                accessibilityNodeInfoObtain.setPackageName(context.getPackageName());
                SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) linearLayout;
                accessibilityNodeInfoObtain.setSource(seslSpinningDatePickerSpinner);
                t1Var.getClass();
                if (t1Var.f2741m.compareTo(t1Var.f2737k) > 0) {
                    accessibilityNodeInfoObtain.addChild(seslSpinningDatePickerSpinner, 1);
                }
                accessibilityNodeInfoObtain.addChild(seslSpinningDatePickerSpinner, 2);
                t1Var.getClass();
                if (t1Var.f2741m.compareTo(t1Var.f2739l) < 0) {
                    accessibilityNodeInfoObtain.addChild(seslSpinningDatePickerSpinner, 3);
                }
                accessibilityNodeInfoObtain.setParent((View) seslSpinningDatePickerSpinner.getParentForAccessibility());
                accessibilityNodeInfoObtain.setEnabled(seslSpinningDatePickerSpinner.isEnabled());
                accessibilityNodeInfoObtain.setScrollable(true);
                float fZ = xn.s.z(context.getResources());
                rect.set(scrollX, scrollY, i10, i11);
                f(rect, fZ);
                accessibilityNodeInfoObtain.setBoundsInParent(rect);
                seslSpinningDatePickerSpinner.getClass();
                accessibilityNodeInfoObtain.setVisibleToUser(zn.a.N(null, seslSpinningDatePickerSpinner));
                seslSpinningDatePickerSpinner.getLocationOnScreen(iArr);
                rect.offset(iArr[0], iArr[1]);
                f(rect, fZ);
                accessibilityNodeInfoObtain.setBoundsInScreen(rect);
                if (this.f2699c != -1) {
                    accessibilityNodeInfoObtain.addAction(64);
                } else {
                    accessibilityNodeInfoObtain.addAction(128);
                }
                if (seslSpinningDatePickerSpinner.isEnabled()) {
                    Calendar calendar = t1Var.f2741m;
                    if (calendar.compareTo(t1Var.f2739l) < 0) {
                        accessibilityNodeInfoObtain.addAction(AppTransitionParams.TransitionParams.FLAG_SCALE);
                    }
                    if (calendar.compareTo(t1Var.f2737k) > 0) {
                        accessibilityNodeInfoObtain.addAction(AppTransitionParams.TransitionParams.FLAG_CROP);
                    }
                }
                return accessibilityNodeInfoObtain;
            }
            int i12 = t1Var.J;
            if (i6 == 1) {
                return a(1, scrollX, scrollY, (right - left) + scrollX, t1Var.N + i12, d());
            }
            if (i6 == 2) {
                int i13 = t1Var.N + i12;
                int i14 = (right - left) + scrollX;
                int i15 = t1Var.O - i12;
                AccessibilityNodeInfo accessibilityNodeInfoObtain2 = AccessibilityNodeInfo.obtain();
                accessibilityNodeInfoObtain2.setPackageName(context.getPackageName());
                SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner2 = (SeslSpinningDatePickerSpinner) linearLayout;
                accessibilityNodeInfoObtain2.setSource(seslSpinningDatePickerSpinner2, 2);
                accessibilityNodeInfoObtain2.setParent(seslSpinningDatePickerSpinner2);
                accessibilityNodeInfoObtain2.setText(c() + context.getString(R.string.sesl_date_picker_switch_to_calendar_description));
                accessibilityNodeInfoObtain2.setClickable(true);
                accessibilityNodeInfoObtain2.setEnabled(seslSpinningDatePickerSpinner2.isEnabled());
                if (this.f2699c != 2) {
                    accessibilityNodeInfoObtain2.setAccessibilityFocused(false);
                    accessibilityNodeInfoObtain2.addAction(64);
                } else {
                    accessibilityNodeInfoObtain2.setAccessibilityFocused(true);
                    accessibilityNodeInfoObtain2.addAction(128);
                }
                rect.set(scrollX, i13, i14, i15);
                seslSpinningDatePickerSpinner2.getClass();
                accessibilityNodeInfoObtain2.setVisibleToUser(zn.a.N(rect, seslSpinningDatePickerSpinner2));
                accessibilityNodeInfoObtain2.setBoundsInParent(rect);
                seslSpinningDatePickerSpinner2.getLocationOnScreen(iArr);
                rect.offset(iArr[0], iArr[1]);
                accessibilityNodeInfoObtain2.setBoundsInScreen(rect);
                return accessibilityNodeInfoObtain2;
            }
            if (i6 == 3) {
                return a(3, scrollX, t1Var.O - i12, (right - left) + scrollX, (bottom - top) + scrollY, e());
            }
        }
        AccessibilityNodeInfo accessibilityNodeInfoCreateAccessibilityNodeInfo = super.createAccessibilityNodeInfo(i6);
        return accessibilityNodeInfoCreateAccessibilityNodeInfo == null ? AccessibilityNodeInfo.obtain() : accessibilityNodeInfoCreateAccessibilityNodeInfo;
    }

    public final String d() {
        t1 t1Var = this.f2700d;
        Calendar calendar = (Calendar) t1Var.f2741m.clone();
        calendar.add(5, -1);
        t1Var.getClass();
        if (calendar.compareTo(t1Var.f2737k) < 0) {
            return null;
        }
        t1Var.getClass();
        StringBuilder sb2 = new StringBuilder();
        sb2.append(t1Var.k(calendar));
        sb2.append(", ");
        return com.honeyspace.ui.common.parser.a.m(sb2, t1Var.f2722c, ", ");
    }

    public final String e() {
        t1 t1Var = this.f2700d;
        Calendar calendar = (Calendar) t1Var.f2741m.clone();
        calendar.add(5, 1);
        t1Var.getClass();
        if (calendar.compareTo(t1Var.f2739l) > 0) {
            return null;
        }
        t1Var.getClass();
        StringBuilder sb2 = new StringBuilder();
        sb2.append(t1Var.k(calendar));
        sb2.append(", ");
        return com.honeyspace.ui.common.parser.a.m(sb2, t1Var.f2722c, ", ");
    }

    @Override // android.view.accessibility.AccessibilityNodeProvider
    public final List findAccessibilityNodeInfosByText(String str, int i6) {
        if (TextUtils.isEmpty(str)) {
            return Collections.emptyList();
        }
        String lowerCase = str.toLowerCase();
        ArrayList arrayList = new ArrayList();
        if (i6 == -1) {
            b(1, lowerCase, arrayList);
            b(2, lowerCase, arrayList);
            b(3, lowerCase, arrayList);
            return arrayList;
        }
        if (i6 != 1 && i6 != 2 && i6 != 3) {
            return super.findAccessibilityNodeInfosByText(str, i6);
        }
        b(i6, lowerCase, arrayList);
        return arrayList;
    }

    public final void g(int i6, int i10, String str) {
        t1 t1Var = this.f2700d;
        if (t1Var.H0.isEnabled()) {
            AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i10);
            accessibilityEventObtain.setClassName(Button.class.getName());
            accessibilityEventObtain.setPackageName(t1Var.f2661a.getPackageName());
            accessibilityEventObtain.getText().add(str);
            accessibilityEventObtain.setEnabled(((SeslSpinningDatePickerSpinner) t1Var.f2662b).isEnabled());
            accessibilityEventObtain.setSource((SeslSpinningDatePickerSpinner) t1Var.f2662b, i6);
            LinearLayout linearLayout = t1Var.f2662b;
            ((SeslSpinningDatePickerSpinner) linearLayout).requestSendAccessibilityEvent((SeslSpinningDatePickerSpinner) linearLayout, accessibilityEventObtain);
        }
    }

    public final void h(int i6, int i10) {
        t1 t1Var = this.f2700d;
        if (i6 == 1) {
            t1Var.getClass();
            if (t1Var.f2741m.compareTo(t1Var.f2737k) > 0) {
                g(i6, i10, d());
                return;
            }
            return;
        }
        if (i6 != 2) {
            if (i6 != 3) {
                return;
            }
            t1Var.getClass();
            if (t1Var.f2741m.compareTo(t1Var.f2739l) < 0) {
                g(i6, i10, e());
                return;
            }
            return;
        }
        if (t1Var.H0.isEnabled()) {
            AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i10);
            Context context = t1Var.f2661a;
            accessibilityEventObtain.setPackageName(context.getPackageName());
            accessibilityEventObtain.getText().add(c() + context.getString(R.string.sesl_date_picker_switch_to_calendar_description));
            SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) t1Var.f2662b;
            accessibilityEventObtain.setEnabled(seslSpinningDatePickerSpinner.isEnabled());
            accessibilityEventObtain.setSource(seslSpinningDatePickerSpinner, 2);
            seslSpinningDatePickerSpinner.requestSendAccessibilityEvent(seslSpinningDatePickerSpinner, accessibilityEventObtain);
        }
    }

    @Override // android.view.accessibility.AccessibilityNodeProvider
    public final boolean performAction(int i6, int i10, Bundle bundle) {
        t1 t1Var = this.f2700d;
        if (t1Var.f0) {
            return false;
        }
        LinearLayout linearLayout = t1Var.f2662b;
        int right = ((SeslSpinningDatePickerSpinner) linearLayout).getRight();
        int bottom = ((SeslSpinningDatePickerSpinner) linearLayout).getBottom();
        if (i6 != -1) {
            if (i6 == 1) {
                if (i10 == 16) {
                    if (!((SeslSpinningDatePickerSpinner) linearLayout).isEnabled()) {
                        return false;
                    }
                    t1Var.N(false);
                    t1Var.a(false);
                    h(i6, 1);
                    t1Var.N(true);
                    return true;
                }
                if (i10 == 64) {
                    if (this.f2699c == i6) {
                        return false;
                    }
                    this.f2699c = i6;
                    h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, 0, right, t1Var.N);
                    return true;
                }
                if (i10 != 128 || this.f2699c != i6) {
                    return false;
                }
                this.f2699c = Integer.MIN_VALUE;
                h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, 0, right, t1Var.N);
                return true;
            }
            if (i6 == 2) {
                if (i10 == 16) {
                    if (!((SeslSpinningDatePickerSpinner) linearLayout).isEnabled()) {
                        return false;
                    }
                    t1Var.O();
                    return true;
                }
                if (i10 == 64) {
                    if (this.f2699c == i6) {
                        return false;
                    }
                    this.f2699c = i6;
                    h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, t1Var.N, right, t1Var.O);
                    return true;
                }
                if (i10 != 128 || this.f2699c != i6) {
                    return false;
                }
                this.f2699c = Integer.MIN_VALUE;
                h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, t1Var.N, right, t1Var.O);
                return true;
            }
            if (i6 == 3) {
                if (i10 == 16) {
                    if (!((SeslSpinningDatePickerSpinner) linearLayout).isEnabled()) {
                        return false;
                    }
                    t1Var.N(false);
                    t1Var.a(true);
                    h(i6, 1);
                    t1Var.N(true);
                    return true;
                }
                if (i10 == 64) {
                    if (this.f2699c == i6) {
                        return false;
                    }
                    this.f2699c = i6;
                    h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, t1Var.O, right, bottom);
                    return true;
                }
                if (i10 != 128 || this.f2699c != i6) {
                    return false;
                }
                this.f2699c = Integer.MIN_VALUE;
                h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                ((SeslSpinningDatePickerSpinner) linearLayout).invalidate(0, t1Var.O, right, bottom);
                return true;
            }
        } else {
            if (i10 == 64) {
                if (this.f2699c == i6) {
                    return false;
                }
                this.f2699c = i6;
                zn.a.U((SeslSpinningDatePickerSpinner) linearLayout);
                return true;
            }
            if (i10 == 128) {
                if (this.f2699c != i6) {
                    return false;
                }
                this.f2699c = Integer.MIN_VALUE;
                SeslSpinningDatePickerSpinner seslSpinningDatePickerSpinner = (SeslSpinningDatePickerSpinner) linearLayout;
                Method methodT = k9.c.T(View.class, "clearAccessibilityFocus", new Class[0]);
                if (methodT != null) {
                    k9.c.m0(seslSpinningDatePickerSpinner, methodT, new Object[0]);
                }
                return true;
            }
            Calendar calendar = t1Var.f2741m;
            if (i10 == 4096) {
                if (!((SeslSpinningDatePickerSpinner) linearLayout).isEnabled() || calendar.compareTo(t1Var.f2739l) >= 0) {
                    return false;
                }
                t1Var.N(false);
                t1Var.a(true);
                t1Var.N(true);
                return true;
            }
            if (i10 == 8192) {
                if (!((SeslSpinningDatePickerSpinner) linearLayout).isEnabled() || calendar.compareTo(t1Var.f2737k) <= 0) {
                    return false;
                }
                t1Var.N(false);
                t1Var.a(false);
                t1Var.N(true);
                return true;
            }
        }
        return super.performAction(i6, i10, bundle);
    }
}
