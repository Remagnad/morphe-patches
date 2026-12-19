package androidx.picker.widget;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextUtils;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeProvider;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.NumberPicker;
import android.widget.TextView;
import com.honeyspace.transition.data.AppTransitionParams;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b1 extends AccessibilityNodeProvider {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f2520e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Rect f2521a = new Rect();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f2522b = new int[2];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2523c = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ e1 f2524d;

    public b1(e1 e1Var) {
        this.f2524d = e1Var;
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
        e1 e1Var = this.f2524d;
        accessibilityNodeInfoObtain.setPackageName(e1Var.f2661a.getPackageName());
        accessibilityNodeInfoObtain.setSource((SeslNumberPicker) e1Var.f2662b, i6);
        accessibilityNodeInfoObtain.setParent((SeslNumberPicker) e1Var.f2662b);
        accessibilityNodeInfoObtain.setText(str);
        accessibilityNodeInfoObtain.setTooltipText(e1Var.f2553d);
        accessibilityNodeInfoObtain.setClickable(true);
        accessibilityNodeInfoObtain.setLongClickable(true);
        accessibilityNodeInfoObtain.setEnabled(((SeslNumberPicker) e1Var.f2662b).isEnabled());
        Rect rect = this.f2521a;
        rect.set(i10, i11, i12, i13);
        SeslNumberPicker seslNumberPicker = (SeslNumberPicker) e1Var.f2662b;
        seslNumberPicker.getClass();
        accessibilityNodeInfoObtain.setVisibleToUser(zn.a.N(rect, seslNumberPicker));
        accessibilityNodeInfoObtain.setBoundsInParent(rect);
        SeslNumberPicker seslNumberPicker2 = (SeslNumberPicker) e1Var.f2662b;
        int[] iArr = this.f2522b;
        seslNumberPicker2.getLocationOnScreen(iArr);
        rect.offset(iArr[0], iArr[1]);
        accessibilityNodeInfoObtain.setBoundsInScreen(rect);
        if (this.f2523c != i6) {
            accessibilityNodeInfoObtain.addAction(64);
        } else {
            accessibilityNodeInfoObtain.addAction(128);
        }
        if (((SeslNumberPicker) e1Var.f2662b).isEnabled()) {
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
            Editable text = this.f2524d.f2555e.getText();
            if (TextUtils.isEmpty(text) || !text.toString().toLowerCase().contains(str)) {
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

    public final String c(boolean z2) {
        String strM;
        e1 e1Var = this.f2524d;
        int iQ = e1Var.f2574o;
        if (e1Var.P) {
            iQ = e1Var.q(iQ);
        }
        if (iQ <= e1Var.f2572n) {
            String[] strArr = e1Var.f2568l;
            strM = strArr == null ? e1Var.m(iQ) : strArr[iQ - e1Var.f2570m];
        } else {
            strM = null;
        }
        return (strM == null || !z2) ? strM : com.honeyspace.ui.common.parser.a.m(com.honeyspace.ui.common.parser.a.q(strM, ", "), e1Var.f2553d, ", ");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7, types: [boolean] */
    /* JADX WARN: Type inference failed for: r7v8 */
    @Override // android.view.accessibility.AccessibilityNodeProvider
    public final AccessibilityNodeInfo createAccessibilityNodeInfo(int i6) {
        ?? r10;
        e1 e1Var = this.f2524d;
        int left = ((SeslNumberPicker) e1Var.f2662b).getLeft();
        LinearLayout linearLayout = e1Var.f2662b;
        int right = ((SeslNumberPicker) linearLayout).getRight();
        int top = ((SeslNumberPicker) linearLayout).getTop();
        int bottom = ((SeslNumberPicker) linearLayout).getBottom();
        int scrollX = ((SeslNumberPicker) linearLayout).getScrollX();
        int scrollY = ((SeslNumberPicker) linearLayout).getScrollY();
        if (e1Var.f2549b0 != -1 || e1Var.Y != Integer.MIN_VALUE) {
            int[] iArr = this.f2522b;
            Rect rect = this.f2521a;
            if (i6 == -1) {
                int i10 = (right - left) + scrollX;
                int i11 = (bottom - top) + scrollY;
                AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain();
                accessibilityNodeInfoObtain.setClassName(NumberPicker.class.getName());
                Context context = e1Var.f2661a;
                accessibilityNodeInfoObtain.setPackageName(context.getPackageName());
                SeslNumberPicker seslNumberPicker = (SeslNumberPicker) linearLayout;
                accessibilityNodeInfoObtain.setSource(seslNumberPicker);
                if (e1Var.P || e1Var.f2574o > e1Var.f2570m) {
                    accessibilityNodeInfoObtain.addChild(seslNumberPicker, 1);
                }
                accessibilityNodeInfoObtain.addChild(seslNumberPicker, 2);
                if (e1Var.P || e1Var.f2574o < e1Var.f2572n) {
                    accessibilityNodeInfoObtain.addChild(seslNumberPicker, 3);
                }
                accessibilityNodeInfoObtain.setParent((View) seslNumberPicker.getParentForAccessibility());
                accessibilityNodeInfoObtain.setEnabled(seslNumberPicker.isEnabled());
                accessibilityNodeInfoObtain.setScrollable(true);
                float fZ = xn.s.z(context.getResources());
                rect.set(scrollX, scrollY, i10, i11);
                f(rect, fZ);
                accessibilityNodeInfoObtain.setBoundsInParent(rect);
                seslNumberPicker.getClass();
                accessibilityNodeInfoObtain.setVisibleToUser(zn.a.N(null, seslNumberPicker));
                seslNumberPicker.getLocationOnScreen(iArr);
                rect.offset(iArr[0], iArr[1]);
                f(rect, fZ);
                accessibilityNodeInfoObtain.setBoundsInScreen(rect);
                if (this.f2523c != -1) {
                    accessibilityNodeInfoObtain.addAction(64);
                } else {
                    accessibilityNodeInfoObtain.addAction(128);
                }
                if (seslNumberPicker.isEnabled()) {
                    if (e1Var.P || e1Var.f2574o < e1Var.f2572n) {
                        accessibilityNodeInfoObtain.addAction(AppTransitionParams.TransitionParams.FLAG_SCALE);
                    }
                    if (e1Var.P || e1Var.f2574o > e1Var.f2570m) {
                        accessibilityNodeInfoObtain.addAction(AppTransitionParams.TransitionParams.FLAG_CROP);
                    }
                }
                return accessibilityNodeInfoObtain;
            }
            int i12 = e1Var.R;
            if (i6 == 1) {
                return a(1, scrollX, scrollY, (right - left) + scrollX, e1Var.W + i12, d());
            }
            if (i6 == 2) {
                int i13 = e1Var.W + i12;
                int i14 = (right - left) + scrollX;
                int i15 = e1Var.X - i12;
                AccessibilityNodeInfo accessibilityNodeInfoCreateAccessibilityNodeInfo = e1Var.f2555e.createAccessibilityNodeInfo();
                SeslNumberPicker seslNumberPicker2 = (SeslNumberPicker) linearLayout;
                accessibilityNodeInfoCreateAccessibilityNodeInfo.setSource(seslNumberPicker2, 2);
                if (this.f2523c != 2) {
                    r10 = 0;
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.setAccessibilityFocused(false);
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.addAction(64);
                } else {
                    r10 = 0;
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.setAccessibilityFocused(true);
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.addAction(128);
                }
                if (!e1Var.f0) {
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.setClassName(TextView.class.getName());
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.setText(c(r10));
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.setTooltipText(e1Var.f2553d);
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.setSelected(true);
                    accessibilityNodeInfoCreateAccessibilityNodeInfo.setAccessibilityFocused(r10);
                }
                rect.set(scrollX, i13, i14, i15);
                seslNumberPicker2.getClass();
                accessibilityNodeInfoCreateAccessibilityNodeInfo.setVisibleToUser(zn.a.N(rect, seslNumberPicker2));
                accessibilityNodeInfoCreateAccessibilityNodeInfo.setBoundsInParent(rect);
                seslNumberPicker2.getLocationOnScreen(iArr);
                rect.offset(iArr[r10], iArr[1]);
                accessibilityNodeInfoCreateAccessibilityNodeInfo.setBoundsInScreen(rect);
                return accessibilityNodeInfoCreateAccessibilityNodeInfo;
            }
            if (i6 == 3) {
                return a(3, scrollX, e1Var.X - i12, (right - left) + scrollX, (bottom - top) + scrollY, e());
            }
        }
        AccessibilityNodeInfo accessibilityNodeInfoCreateAccessibilityNodeInfo2 = super.createAccessibilityNodeInfo(i6);
        return accessibilityNodeInfoCreateAccessibilityNodeInfo2 == null ? AccessibilityNodeInfo.obtain() : accessibilityNodeInfoCreateAccessibilityNodeInfo2;
    }

    public final String d() {
        e1 e1Var = this.f2524d;
        int i6 = e1Var.f2576p;
        if (i6 == 1 || !e1Var.f2578q) {
            i6 = 1;
        }
        int iQ = e1Var.f2574o - i6;
        if (e1Var.P) {
            iQ = e1Var.q(iQ);
        }
        int i10 = e1Var.f2570m;
        if (iQ < i10) {
            return null;
        }
        String[] strArr = e1Var.f2568l;
        return strArr == null ? e1Var.m(iQ) : strArr[iQ - i10];
    }

    public final String e() {
        e1 e1Var = this.f2524d;
        int i6 = e1Var.f2576p;
        if (i6 == 1 || !e1Var.f2578q) {
            i6 = 1;
        }
        int iQ = e1Var.f2574o + i6;
        if (e1Var.P) {
            iQ = e1Var.q(iQ);
        }
        if (iQ > e1Var.f2572n) {
            return null;
        }
        String[] strArr = e1Var.f2568l;
        return strArr == null ? e1Var.m(iQ) : strArr[iQ - e1Var.f2570m];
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
        e1 e1Var = this.f2524d;
        if (e1Var.X0.isEnabled()) {
            AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i10);
            accessibilityEventObtain.setClassName(Button.class.getName());
            accessibilityEventObtain.setPackageName(e1Var.f2661a.getPackageName());
            accessibilityEventObtain.getText().add(str);
            accessibilityEventObtain.setEnabled(((SeslNumberPicker) e1Var.f2662b).isEnabled());
            accessibilityEventObtain.setSource((SeslNumberPicker) e1Var.f2662b, i6);
            LinearLayout linearLayout = e1Var.f2662b;
            ((SeslNumberPicker) linearLayout).requestSendAccessibilityEvent((SeslNumberPicker) linearLayout, accessibilityEventObtain);
        }
    }

    public final void h(int i6, int i10) {
        e1 e1Var = this.f2524d;
        if (i6 == 1) {
            if (e1Var.P || e1Var.f2574o > e1Var.f2570m) {
                g(i6, i10, d());
                return;
            }
            return;
        }
        if (i6 != 2) {
            if (i6 != 3) {
                return;
            }
            if (e1Var.P || e1Var.f2574o < e1Var.f2572n) {
                g(i6, i10, e());
                return;
            }
            return;
        }
        if (e1Var.X0.isEnabled()) {
            AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i10);
            EditText editText = e1Var.f2555e;
            editText.onInitializeAccessibilityEvent(accessibilityEventObtain);
            editText.onPopulateAccessibilityEvent(accessibilityEventObtain);
            SeslNumberPicker seslNumberPicker = (SeslNumberPicker) e1Var.f2662b;
            accessibilityEventObtain.setSource(seslNumberPicker, 2);
            seslNumberPicker.requestSendAccessibilityEvent(seslNumberPicker, accessibilityEventObtain);
        }
    }

    @Override // android.view.accessibility.AccessibilityNodeProvider
    public final boolean performAction(int i6, int i10, Bundle bundle) {
        e1 e1Var = this.f2524d;
        if (e1Var.f2571m0) {
            return false;
        }
        LinearLayout linearLayout = e1Var.f2662b;
        int right = ((SeslNumberPicker) linearLayout).getRight();
        int bottom = ((SeslNumberPicker) linearLayout).getBottom();
        if (i6 != -1) {
            if (i6 == 1) {
                if (i10 == 16) {
                    if (!((SeslNumberPicker) linearLayout).isEnabled()) {
                        return false;
                    }
                    e1Var.o0(false);
                    e1Var.c(false);
                    h(i6, 1);
                    e1Var.o0(true);
                    return true;
                }
                if (i10 == 64) {
                    if (this.f2523c == i6) {
                        return false;
                    }
                    this.f2523c = i6;
                    h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ((SeslNumberPicker) linearLayout).invalidate(0, 0, right, e1Var.W);
                    return true;
                }
                if (i10 != 128 || this.f2523c != i6) {
                    return false;
                }
                this.f2523c = Integer.MIN_VALUE;
                h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                ((SeslNumberPicker) linearLayout).invalidate(0, 0, right, e1Var.W);
                return true;
            }
            if (i6 == 2) {
                EditText editText = e1Var.f2555e;
                if (i10 == 1) {
                    if (!((SeslNumberPicker) linearLayout).isEnabled() || editText.isFocused()) {
                        return false;
                    }
                    return editText.requestFocus();
                }
                if (i10 == 2) {
                    if (!((SeslNumberPicker) linearLayout).isEnabled() || !editText.isFocused()) {
                        return false;
                    }
                    editText.clearFocus();
                    return true;
                }
                if (i10 == 16) {
                    if (!((SeslNumberPicker) linearLayout).isEnabled()) {
                        return false;
                    }
                    if (e1Var.f0) {
                        e1Var.n0();
                    }
                    return true;
                }
                if (i10 == 32) {
                    if (!((SeslNumberPicker) linearLayout).isEnabled()) {
                        return false;
                    }
                    e1Var.M();
                    return true;
                }
                if (i10 == 64) {
                    if (this.f2523c == i6) {
                        return false;
                    }
                    this.f2523c = i6;
                    h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ((SeslNumberPicker) linearLayout).invalidate(0, e1Var.W, right, e1Var.X);
                    return true;
                }
                if (i10 != 128) {
                    return editText.performAccessibilityAction(i10, bundle);
                }
                if (this.f2523c != i6) {
                    return false;
                }
                this.f2523c = Integer.MIN_VALUE;
                h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                ((SeslNumberPicker) linearLayout).invalidate(0, e1Var.W, right, e1Var.X);
                return true;
            }
            if (i6 == 3) {
                if (i10 == 16) {
                    if (!((SeslNumberPicker) linearLayout).isEnabled()) {
                        return false;
                    }
                    e1Var.o0(false);
                    e1Var.c(true);
                    h(i6, 1);
                    e1Var.o0(true);
                    return true;
                }
                if (i10 == 64) {
                    if (this.f2523c == i6) {
                        return false;
                    }
                    this.f2523c = i6;
                    h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ((SeslNumberPicker) linearLayout).invalidate(0, e1Var.X, right, bottom);
                    return true;
                }
                if (i10 != 128 || this.f2523c != i6) {
                    return false;
                }
                this.f2523c = Integer.MIN_VALUE;
                h(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                ((SeslNumberPicker) linearLayout).invalidate(0, e1Var.X, right, bottom);
                return true;
            }
        } else {
            if (i10 == 64) {
                if (this.f2523c == i6) {
                    return false;
                }
                this.f2523c = i6;
                zn.a.U((SeslNumberPicker) linearLayout);
                return true;
            }
            if (i10 == 128) {
                if (this.f2523c != i6) {
                    return false;
                }
                this.f2523c = Integer.MIN_VALUE;
                SeslNumberPicker seslNumberPicker = (SeslNumberPicker) linearLayout;
                Method methodT = k9.c.T(View.class, "clearAccessibilityFocus", new Class[0]);
                if (methodT != null) {
                    k9.c.m0(seslNumberPicker, methodT, new Object[0]);
                }
                return true;
            }
            if (i10 == 4096) {
                if (!((SeslNumberPicker) linearLayout).isEnabled() || (!e1Var.P && e1Var.f2574o >= e1Var.f2572n)) {
                    return false;
                }
                e1Var.o0(false);
                e1Var.c(true);
                e1Var.o0(true);
                return true;
            }
            if (i10 == 8192) {
                if (!((SeslNumberPicker) linearLayout).isEnabled() || (!e1Var.P && e1Var.f2574o <= e1Var.f2570m)) {
                    return false;
                }
                e1Var.o0(false);
                e1Var.c(false);
                e1Var.o0(true);
                return true;
            }
        }
        return super.performAction(i6, i10, bundle);
    }
}
