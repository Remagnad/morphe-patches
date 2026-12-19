package y0;

import android.util.Log;
import android.view.View;
import android.view.ViewParent;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import com.android.systemui.shared.launcher.ViewCompat;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.WeakHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public abstract class y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static WeakHashMap f25901a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int[] f25902b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final h0 f25903c;

    static {
        new AtomicInteger(1);
        f25901a = null;
        f25902b = new int[]{R.id.accessibility_custom_action_0, R.id.accessibility_custom_action_1, R.id.accessibility_custom_action_2, R.id.accessibility_custom_action_3, R.id.accessibility_custom_action_4, R.id.accessibility_custom_action_5, R.id.accessibility_custom_action_6, R.id.accessibility_custom_action_7, R.id.accessibility_custom_action_8, R.id.accessibility_custom_action_9, R.id.accessibility_custom_action_10, R.id.accessibility_custom_action_11, R.id.accessibility_custom_action_12, R.id.accessibility_custom_action_13, R.id.accessibility_custom_action_14, R.id.accessibility_custom_action_15, R.id.accessibility_custom_action_16, R.id.accessibility_custom_action_17, R.id.accessibility_custom_action_18, R.id.accessibility_custom_action_19, R.id.accessibility_custom_action_20, R.id.accessibility_custom_action_21, R.id.accessibility_custom_action_22, R.id.accessibility_custom_action_23, R.id.accessibility_custom_action_24, R.id.accessibility_custom_action_25, R.id.accessibility_custom_action_26, R.id.accessibility_custom_action_27, R.id.accessibility_custom_action_28, R.id.accessibility_custom_action_29, R.id.accessibility_custom_action_30, R.id.accessibility_custom_action_31};
        new Object() { // from class: y0.f0
        };
        f25903c = new h0();
    }

    public static j1 a(View view) {
        if (f25901a == null) {
            f25901a = new WeakHashMap();
        }
        j1 j1Var = (j1) f25901a.get(view);
        if (j1Var != null) {
            return j1Var;
        }
        j1 j1Var2 = new j1(view);
        f25901a.put(view, j1Var2);
        return j1Var2;
    }

    public static y1 b(View view, y1 y1Var) {
        WindowInsets windowInsetsE = y1Var.e();
        if (windowInsetsE != null) {
            WindowInsets windowInsetsA = o0.a(view, windowInsetsE);
            if (!windowInsetsA.equals(windowInsetsE)) {
                return y1.f(view, windowInsetsA);
            }
        }
        return y1Var;
    }

    public static ArrayList c(View view) {
        ArrayList arrayList = (ArrayList) view.getTag(R.id.tag_accessibility_actions);
        if (arrayList != null) {
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList();
        view.setTag(R.id.tag_accessibility_actions, arrayList2);
        return arrayList2;
    }

    public static boolean d(View view) {
        return n0.b(view);
    }

    public static boolean e(View view) {
        return n0.c(view);
    }

    public static void f(int i6, View view) {
        AccessibilityManager accessibilityManager = (AccessibilityManager) view.getContext().getSystemService("accessibility");
        if (accessibilityManager.isEnabled()) {
            int i10 = R.id.tag_accessibility_pane_title;
            int i11 = 8;
            int i12 = 28;
            int i13 = 1;
            boolean z2 = ((CharSequence) new g0(i10, i11, i12, i13).b(view)) != null && view.isShown() && view.getWindowVisibility() == 0;
            if (n0.a(view) != 0 || z2) {
                AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain();
                accessibilityEventObtain.setEventType(z2 ? 32 : ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
                n0.g(accessibilityEventObtain, i6);
                if (z2) {
                    accessibilityEventObtain.getText().add((CharSequence) new g0(i10, i11, i12, i13).b(view));
                    if (k0.c(view) == 0) {
                        k0.s(view, 1);
                    }
                    for (ViewParent parent = view.getParent(); parent instanceof View; parent = parent.getParent()) {
                        if (k0.c((View) parent) == 4) {
                            k0.s(view, 2);
                            break;
                        }
                    }
                }
                view.sendAccessibilityEventUnchecked(accessibilityEventObtain);
                return;
            }
            if (i6 != 32) {
                if (view.getParent() != null) {
                    try {
                        n0.e(view.getParent(), view, view, i6);
                        return;
                    } catch (AbstractMethodError e3) {
                        Log.e("ViewCompat", view.getParent().getClass().getSimpleName().concat(" does not fully implement ViewParent"), e3);
                        return;
                    }
                }
                return;
            }
            AccessibilityEvent accessibilityEventObtain2 = AccessibilityEvent.obtain();
            view.onInitializeAccessibilityEvent(accessibilityEventObtain2);
            accessibilityEventObtain2.setEventType(32);
            n0.g(accessibilityEventObtain2, i6);
            accessibilityEventObtain2.setSource(view);
            view.onPopulateAccessibilityEvent(accessibilityEventObtain2);
            accessibilityEventObtain2.getText().add((CharSequence) new g0(i10, i11, i12, i13).b(view));
            accessibilityManager.sendAccessibilityEvent(accessibilityEventObtain2);
        }
    }

    public static y1 g(View view, y1 y1Var) {
        WindowInsets windowInsetsE = y1Var.e();
        if (windowInsetsE != null) {
            WindowInsets windowInsetsB = o0.b(view, windowInsetsE);
            if (!windowInsetsB.equals(windowInsetsE)) {
                return y1.f(view, windowInsetsB);
            }
        }
        return y1Var;
    }

    public static void h(int i6, View view) {
        ArrayList arrayListC = c(view);
        for (int i10 = 0; i10 < arrayListC.size(); i10++) {
            if (((z0.f) arrayListC.get(i10)).a() == i6) {
                arrayListC.remove(i10);
                return;
            }
        }
    }

    public static void i(View view, z0.f fVar, z0.u uVar) {
        c cVar;
        if (uVar == null) {
            h(fVar.a(), view);
            f(0, view);
            return;
        }
        z0.f fVar2 = new z0.f(null, fVar.f26199b, null, uVar, fVar.f26200c);
        View.AccessibilityDelegate accessibilityDelegateA = v0.a(view);
        if (accessibilityDelegateA == null) {
            cVar = null;
        } else {
            cVar = accessibilityDelegateA instanceof a ? ((a) accessibilityDelegateA).f25820a : new c(accessibilityDelegateA);
        }
        if (cVar == null) {
            cVar = new c();
        }
        j(view, cVar);
        h(fVar2.a(), view);
        c(view).add(fVar2);
        f(0, view);
    }

    public static void j(View view, c cVar) {
        if (cVar == null && (v0.a(view) instanceof a)) {
            cVar = new c();
        }
        view.setAccessibilityDelegate(cVar == null ? null : cVar.getBridge());
    }

    public static void k(View view, CharSequence charSequence) {
        new g0(R.id.tag_accessibility_pane_title, 8, 28, 1 == true ? 1 : 0).c(view, charSequence);
        h0 h0Var = f25903c;
        if (charSequence == null) {
            h0Var.f25858e.remove(view);
            view.removeOnAttachStateChangeListener(h0Var);
            k0.o(view.getViewTreeObserver(), h0Var);
        } else {
            h0Var.f25858e.put(view, Boolean.valueOf(view.isShown() && view.getWindowVisibility() == 0));
            view.addOnAttachStateChangeListener(h0Var);
            if (n0.b(view)) {
                view.getViewTreeObserver().addOnGlobalLayoutListener(h0Var);
            }
        }
    }
}
