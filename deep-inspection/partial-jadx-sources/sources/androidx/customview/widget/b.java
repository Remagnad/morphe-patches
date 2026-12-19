package androidx.customview.widget;

import android.graphics.Rect;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.collection.l;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.WeakHashMap;
import y0.k0;
import y0.l0;
import y0.y0;
import z0.k;
import z0.m;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends y0.c {
    private static final String DEFAULT_CLASS_NAME = "android.view.View";
    public static final int HOST_ID = -1;
    public static final int INVALID_ID = Integer.MIN_VALUE;
    private static final Rect INVALID_PARENT_BOUNDS = new Rect(Integer.MAX_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MIN_VALUE);
    private static final c NODE_ADAPTER = new w6.e(15);
    private static final d SPARSE_VALUES_ADAPTER = new w6.e(16);
    private final View mHost;
    private final AccessibilityManager mManager;
    private a mNodeProvider;
    private final Rect mTempScreenRect = new Rect();
    private final Rect mTempParentRect = new Rect();
    private final Rect mTempVisibleRect = new Rect();
    private final int[] mTempGlobalRect = new int[2];
    int mAccessibilityFocusedVirtualViewId = Integer.MIN_VALUE;
    int mKeyboardFocusedVirtualViewId = Integer.MIN_VALUE;
    private int mHoveredVirtualViewId = Integer.MIN_VALUE;

    public b(View view) {
        if (view == null) {
            throw new IllegalArgumentException("View may not be null");
        }
        this.mHost = view;
        this.mManager = (AccessibilityManager) view.getContext().getSystemService("accessibility");
        view.setFocusable(true);
        WeakHashMap weakHashMap = y0.f25901a;
        if (k0.c(view) == 0) {
            k0.s(view, 1);
        }
    }

    public final AccessibilityEvent a(int i6, int i10) {
        if (i6 == -1) {
            AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i10);
            this.mHost.onInitializeAccessibilityEvent(accessibilityEventObtain);
            return accessibilityEventObtain;
        }
        AccessibilityEvent accessibilityEventObtain2 = AccessibilityEvent.obtain(i10);
        z0.g gVarObtainAccessibilityNodeInfo = obtainAccessibilityNodeInfo(i6);
        accessibilityEventObtain2.getText().add(gVarObtainAccessibilityNodeInfo.e());
        AccessibilityNodeInfo accessibilityNodeInfo = gVarObtainAccessibilityNodeInfo.f26202a;
        accessibilityEventObtain2.setContentDescription(accessibilityNodeInfo.getContentDescription());
        accessibilityEventObtain2.setScrollable(accessibilityNodeInfo.isScrollable());
        accessibilityEventObtain2.setPassword(accessibilityNodeInfo.isPassword());
        accessibilityEventObtain2.setEnabled(accessibilityNodeInfo.isEnabled());
        accessibilityEventObtain2.setChecked(accessibilityNodeInfo.isChecked());
        onPopulateEventForVirtualView(i6, accessibilityEventObtain2);
        if (accessibilityEventObtain2.getText().isEmpty() && accessibilityEventObtain2.getContentDescription() == null) {
            throw new RuntimeException("Callbacks must add text or a content description in populateEventForVirtualViewId()");
        }
        accessibilityEventObtain2.setClassName(accessibilityNodeInfo.getClassName());
        m.a(accessibilityEventObtain2, this.mHost, i6);
        accessibilityEventObtain2.setPackageName(this.mHost.getContext().getPackageName());
        return accessibilityEventObtain2;
    }

    public final z0.g b(int i6) {
        AccessibilityNodeInfo accessibilityNodeInfo;
        AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain();
        z0.g gVar = new z0.g(accessibilityNodeInfoObtain);
        accessibilityNodeInfoObtain.setEnabled(true);
        accessibilityNodeInfoObtain.setFocusable(true);
        gVar.h(DEFAULT_CLASS_NAME);
        Rect rect = INVALID_PARENT_BOUNDS;
        gVar.f(rect);
        accessibilityNodeInfoObtain.setBoundsInScreen(rect);
        View view = this.mHost;
        gVar.f26203b = -1;
        accessibilityNodeInfoObtain.setParent(view);
        onPopulateNodeForVirtualView(i6, gVar);
        if (gVar.e() == null && accessibilityNodeInfoObtain.getContentDescription() == null) {
            throw new RuntimeException("Callbacks must add text or a content description in populateNodeForVirtualViewId()");
        }
        gVar.d(this.mTempParentRect);
        if (this.mTempParentRect.equals(rect)) {
            throw new RuntimeException("Callbacks must set parent bounds in populateNodeForVirtualViewId()");
        }
        int actions = accessibilityNodeInfoObtain.getActions();
        if ((actions & 64) != 0) {
            throw new RuntimeException("Callbacks must not add ACTION_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        if ((actions & 128) != 0) {
            throw new RuntimeException("Callbacks must not add ACTION_CLEAR_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        accessibilityNodeInfoObtain.setPackageName(this.mHost.getContext().getPackageName());
        View view2 = this.mHost;
        gVar.f26204c = i6;
        accessibilityNodeInfoObtain.setSource(view2, i6);
        boolean z2 = false;
        if (this.mAccessibilityFocusedVirtualViewId == i6) {
            accessibilityNodeInfoObtain.setAccessibilityFocused(true);
            gVar.a(128);
        } else {
            accessibilityNodeInfoObtain.setAccessibilityFocused(false);
            gVar.a(64);
        }
        boolean z3 = this.mKeyboardFocusedVirtualViewId == i6;
        if (z3) {
            gVar.a(2);
        } else if (accessibilityNodeInfoObtain.isFocusable()) {
            gVar.a(1);
        }
        accessibilityNodeInfoObtain.setFocused(z3);
        this.mHost.getLocationOnScreen(this.mTempGlobalRect);
        accessibilityNodeInfoObtain.getBoundsInScreen(this.mTempScreenRect);
        if (this.mTempScreenRect.equals(rect)) {
            gVar.d(this.mTempScreenRect);
            if (gVar.f26203b != -1) {
                z0.g gVar2 = new z0.g(AccessibilityNodeInfo.obtain());
                int i10 = gVar.f26203b;
                while (true) {
                    accessibilityNodeInfo = gVar2.f26202a;
                    if (i10 == -1) {
                        break;
                    }
                    View view3 = this.mHost;
                    gVar2.f26203b = -1;
                    accessibilityNodeInfo.setParent(view3, -1);
                    gVar2.f(INVALID_PARENT_BOUNDS);
                    onPopulateNodeForVirtualView(i10, gVar2);
                    gVar2.d(this.mTempParentRect);
                    Rect rect2 = this.mTempScreenRect;
                    Rect rect3 = this.mTempParentRect;
                    rect2.offset(rect3.left, rect3.top);
                    i10 = gVar2.f26203b;
                }
                accessibilityNodeInfo.recycle();
            }
            this.mTempScreenRect.offset(this.mTempGlobalRect[0] - this.mHost.getScrollX(), this.mTempGlobalRect[1] - this.mHost.getScrollY());
        }
        if (this.mHost.getLocalVisibleRect(this.mTempVisibleRect)) {
            this.mTempVisibleRect.offset(this.mTempGlobalRect[0] - this.mHost.getScrollX(), this.mTempGlobalRect[1] - this.mHost.getScrollY());
            if (this.mTempScreenRect.intersect(this.mTempVisibleRect)) {
                Rect rect4 = this.mTempScreenRect;
                AccessibilityNodeInfo accessibilityNodeInfo2 = gVar.f26202a;
                accessibilityNodeInfo2.setBoundsInScreen(rect4);
                Rect rect5 = this.mTempScreenRect;
                if (rect5 != null && !rect5.isEmpty() && this.mHost.getWindowVisibility() == 0) {
                    Object parent = this.mHost.getParent();
                    while (true) {
                        if (!(parent instanceof View)) {
                            if (parent == null) {
                                break;
                            }
                            z2 = true;
                            break;
                        }
                        View view4 = (View) parent;
                        if (view4.getAlpha() <= 0.0f || view4.getVisibility() != 0) {
                            break;
                        }
                        parent = view4.getParent();
                    }
                }
                if (z2) {
                    accessibilityNodeInfo2.setVisibleToUser(true);
                }
            }
        }
        return gVar;
    }

    /* JADX WARN: Code duplicated, block: B:99:0x01bc  */
    public final boolean c(int i6, Rect rect) {
        Object obj;
        z0.g gVar;
        int i10;
        boolean z2;
        ArrayList arrayList = new ArrayList();
        getVisibleVirtualViews(arrayList);
        l lVar = new l();
        for (int i11 = 0; i11 < arrayList.size(); i11++) {
            lVar.c(((Integer) arrayList.get(i11)).intValue(), b(((Integer) arrayList.get(i11)).intValue()));
        }
        int i12 = this.mKeyboardFocusedVirtualViewId;
        z0.g gVar2 = i12 == Integer.MIN_VALUE ? null : (z0.g) lVar.b(i12, null);
        int i13 = -1;
        if (i6 == 1 || i6 == 2) {
            View view = this.mHost;
            WeakHashMap weakHashMap = y0.f25901a;
            boolean z3 = l0.d(view) == 1;
            d dVar = SPARSE_VALUES_ADAPTER;
            c cVar = NODE_ADAPTER;
            ((w6.e) dVar).getClass();
            int i14 = lVar.f1438i;
            ArrayList arrayList2 = new ArrayList(i14);
            for (int i15 = 0; i15 < i14; i15++) {
                arrayList2.add((z0.g) lVar.f1437h[i15]);
            }
            Collections.sort(arrayList2, new e(z3, cVar));
            if (i6 == 1) {
                int size = arrayList2.size();
                if (gVar2 != null) {
                    size = arrayList2.indexOf(gVar2);
                }
                int i16 = size - 1;
                if (i16 >= 0) {
                    obj = arrayList2.get(i16);
                } else {
                    obj = null;
                }
            } else {
                if (i6 != 2) {
                    throw new IllegalArgumentException("direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD}.");
                }
                int size2 = arrayList2.size();
                int iLastIndexOf = (gVar2 == null ? -1 : arrayList2.lastIndexOf(gVar2)) + 1;
                if (iLastIndexOf < size2) {
                    obj = arrayList2.get(iLastIndexOf);
                } else {
                    obj = null;
                }
            }
            gVar = (z0.g) obj;
        } else {
            if (i6 != 17 && i6 != 33 && i6 != 66 && i6 != 130) {
                throw new IllegalArgumentException("direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD, FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            Rect rect2 = new Rect();
            int i17 = this.mKeyboardFocusedVirtualViewId;
            if (i17 != Integer.MIN_VALUE) {
                obtainAccessibilityNodeInfo(i17).d(rect2);
            } else if (rect != null) {
                rect2.set(rect);
            } else {
                View view2 = this.mHost;
                int width = view2.getWidth();
                int height = view2.getHeight();
                if (i6 == 17) {
                    rect2.set(width, 0, width, height);
                } else if (i6 == 33) {
                    rect2.set(0, height, width, height);
                } else if (i6 == 66) {
                    rect2.set(-1, 0, -1, height);
                } else {
                    if (i6 != 130) {
                        throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                    }
                    rect2.set(0, -1, width, -1);
                }
            }
            d dVar2 = SPARSE_VALUES_ADAPTER;
            c cVar2 = NODE_ADAPTER;
            Rect rect3 = new Rect(rect2);
            if (i6 == 17) {
                rect3.offset(rect2.width() + 1, 0);
            } else if (i6 == 33) {
                rect3.offset(0, rect2.height() + 1);
            } else if (i6 == 66) {
                rect3.offset(-(rect2.width() + 1), 0);
            } else {
                if (i6 != 130) {
                    throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                }
                rect3.offset(0, -(rect2.height() + 1));
            }
            ((w6.e) dVar2).getClass();
            int i18 = lVar.f1438i;
            Rect rect4 = new Rect();
            gVar = null;
            for (int i19 = 0; i19 < i18; i19++) {
                z0.g gVar3 = (z0.g) lVar.f1437h[i19];
                if (gVar3 != gVar2) {
                    ((w6.e) cVar2).getClass();
                    gVar3.d(rect4);
                    if (k9.c.n0(i6, rect2, rect4)) {
                        if (k9.c.n0(i6, rect2, rect3) && !k9.c.d(i6, rect2, rect4, rect3)) {
                            if (!k9.c.d(i6, rect2, rect3, rect4)) {
                                int iS0 = k9.c.s0(i6, rect2, rect4);
                                int iV0 = k9.c.v0(i6, rect2, rect4);
                                int i20 = (iV0 * iV0) + (iS0 * 13 * iS0);
                                int iS1 = k9.c.s0(i6, rect2, rect3);
                                int iV1 = k9.c.v0(i6, rect2, rect3);
                                if (i20 < (iV1 * iV1) + (iS1 * 13 * iS1)) {
                                }
                            }
                            z2 = false;
                        }
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (z2) {
                        rect3.set(rect4);
                        gVar = gVar3;
                    }
                }
            }
        }
        z0.g gVar4 = gVar;
        if (gVar4 == null) {
            i10 = Integer.MIN_VALUE;
        } else {
            for (int i21 = 0; i21 < lVar.f1438i; i21++) {
                if (lVar.f1437h[i21] == gVar4) {
                    i13 = i21;
                    break;
                }
            }
            i10 = lVar.f1436e[i13];
        }
        return requestKeyboardFocusForVirtualView(i10);
    }

    public final boolean clearKeyboardFocusForVirtualView(int i6) {
        if (this.mKeyboardFocusedVirtualViewId != i6) {
            return false;
        }
        this.mKeyboardFocusedVirtualViewId = Integer.MIN_VALUE;
        onVirtualViewKeyboardFocusChanged(i6, false);
        sendEventForVirtualView(i6, 8);
        return true;
    }

    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        int i6;
        if (!this.mManager.isEnabled() || !this.mManager.isTouchExplorationEnabled()) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action == 7 || action == 9) {
            int virtualViewAt = getVirtualViewAt(motionEvent.getX(), motionEvent.getY());
            int i10 = this.mHoveredVirtualViewId;
            if (i10 != virtualViewAt) {
                this.mHoveredVirtualViewId = virtualViewAt;
                sendEventForVirtualView(virtualViewAt, 128);
                sendEventForVirtualView(i10, 256);
            }
            return virtualViewAt != Integer.MIN_VALUE;
        }
        if (action != 10 || (i6 = this.mHoveredVirtualViewId) == Integer.MIN_VALUE) {
            return false;
        }
        if (i6 != Integer.MIN_VALUE) {
            this.mHoveredVirtualViewId = Integer.MIN_VALUE;
            sendEventForVirtualView(Integer.MIN_VALUE, 128);
            sendEventForVirtualView(i6, 256);
        }
        return true;
    }

    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int i6 = 0;
        if (keyEvent.getAction() == 1) {
            return false;
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode == 61) {
            if (keyEvent.hasNoModifiers()) {
                return c(2, null);
            }
            if (keyEvent.hasModifiers(1)) {
                return c(1, null);
            }
            return false;
        }
        int i10 = 66;
        if (keyCode != 66) {
            switch (keyCode) {
                case 19:
                case 20:
                case 21:
                case 22:
                    if (!keyEvent.hasNoModifiers()) {
                        return false;
                    }
                    if (keyCode == 19) {
                        i10 = 33;
                    } else if (keyCode == 21) {
                        i10 = 17;
                    } else if (keyCode != 22) {
                        i10 = 130;
                    }
                    int repeatCount = keyEvent.getRepeatCount() + 1;
                    boolean z2 = false;
                    while (i6 < repeatCount && c(i10, null)) {
                        i6++;
                        z2 = true;
                    }
                    return z2;
                case 23:
                    break;
                default:
                    return false;
            }
        }
        if (!keyEvent.hasNoModifiers() || keyEvent.getRepeatCount() != 0) {
            return false;
        }
        int i11 = this.mKeyboardFocusedVirtualViewId;
        if (i11 != Integer.MIN_VALUE) {
            onPerformActionForVirtualView(i11, 16, null);
        }
        return true;
    }

    public final int getAccessibilityFocusedVirtualViewId() {
        return this.mAccessibilityFocusedVirtualViewId;
    }

    @Override // y0.c
    public k getAccessibilityNodeProvider(View view) {
        if (this.mNodeProvider == null) {
            this.mNodeProvider = new a(this);
        }
        return this.mNodeProvider;
    }

    @Deprecated
    public int getFocusedVirtualView() {
        return getAccessibilityFocusedVirtualViewId();
    }

    public final int getKeyboardFocusedVirtualViewId() {
        return this.mKeyboardFocusedVirtualViewId;
    }

    public abstract int getVirtualViewAt(float f10, float f11);

    public abstract void getVisibleVirtualViews(List list);

    public final void invalidateRoot() {
        invalidateVirtualView(-1, 1);
    }

    public final void invalidateVirtualView(int i6) {
        invalidateVirtualView(i6, 0);
    }

    public z0.g obtainAccessibilityNodeInfo(int i6) {
        if (i6 != -1) {
            return b(i6);
        }
        AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain(this.mHost);
        z0.g gVar = new z0.g(accessibilityNodeInfoObtain);
        View view = this.mHost;
        WeakHashMap weakHashMap = y0.f25901a;
        view.onInitializeAccessibilityNodeInfo(accessibilityNodeInfoObtain);
        ArrayList arrayList = new ArrayList();
        getVisibleVirtualViews(arrayList);
        if (accessibilityNodeInfoObtain.getChildCount() > 0 && arrayList.size() > 0) {
            throw new RuntimeException("Views cannot have both real and virtual children");
        }
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            gVar.f26202a.addChild(this.mHost, ((Integer) arrayList.get(i10)).intValue());
        }
        return gVar;
    }

    public final void onFocusChanged(boolean z2, int i6, Rect rect) {
        int i10 = this.mKeyboardFocusedVirtualViewId;
        if (i10 != Integer.MIN_VALUE) {
            clearKeyboardFocusForVirtualView(i10);
        }
        if (z2) {
            c(i6, rect);
        }
    }

    @Override // y0.c
    public void onInitializeAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(view, accessibilityEvent);
        onPopulateEventForHost(accessibilityEvent);
    }

    @Override // y0.c
    public void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        super.onInitializeAccessibilityNodeInfo(view, gVar);
        onPopulateNodeForHost(gVar);
    }

    public abstract boolean onPerformActionForVirtualView(int i6, int i10, Bundle bundle);

    public void onPopulateEventForHost(AccessibilityEvent accessibilityEvent) {
    }

    public void onPopulateEventForVirtualView(int i6, AccessibilityEvent accessibilityEvent) {
    }

    public void onPopulateNodeForHost(z0.g gVar) {
    }

    public abstract void onPopulateNodeForVirtualView(int i6, z0.g gVar);

    public void onVirtualViewKeyboardFocusChanged(int i6, boolean z2) {
    }

    /* JADX WARN: Code duplicated, block: B:16:0x002d  */
    public boolean performAction(int i6, int i10, Bundle bundle) {
        int i11;
        seslNotifyPerformAction(i6, i10, bundle);
        if (i6 == -1) {
            View view = this.mHost;
            WeakHashMap weakHashMap = y0.f25901a;
            return k0.j(view, i10, bundle);
        }
        boolean z2 = true;
        if (i10 == 1) {
            return requestKeyboardFocusForVirtualView(i6);
        }
        if (i10 == 2) {
            return clearKeyboardFocusForVirtualView(i6);
        }
        if (i10 != 64) {
            if (i10 != 128) {
                return onPerformActionForVirtualView(i6, i10, bundle);
            }
            if (this.mAccessibilityFocusedVirtualViewId == i6) {
                this.mAccessibilityFocusedVirtualViewId = Integer.MIN_VALUE;
                this.mHost.invalidate();
                sendEventForVirtualView(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET);
            } else {
                z2 = false;
            }
        } else if (this.mManager.isEnabled() && this.mManager.isTouchExplorationEnabled() && (i11 = this.mAccessibilityFocusedVirtualViewId) != i6) {
            if (i11 != Integer.MIN_VALUE) {
                this.mAccessibilityFocusedVirtualViewId = Integer.MIN_VALUE;
                this.mHost.invalidate();
                sendEventForVirtualView(i11, AppTransitionParams.TransitionParams.FLAG_WIDGET);
            }
            this.mAccessibilityFocusedVirtualViewId = i6;
            this.mHost.invalidate();
            sendEventForVirtualView(i6, AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        } else {
            z2 = false;
        }
        return z2;
    }

    public final boolean requestKeyboardFocusForVirtualView(int i6) {
        int i10;
        if ((!this.mHost.isFocused() && !this.mHost.requestFocus()) || (i10 = this.mKeyboardFocusedVirtualViewId) == i6) {
            return false;
        }
        if (i10 != Integer.MIN_VALUE) {
            clearKeyboardFocusForVirtualView(i10);
        }
        if (i6 == Integer.MIN_VALUE) {
            return false;
        }
        this.mKeyboardFocusedVirtualViewId = i6;
        onVirtualViewKeyboardFocusChanged(i6, true);
        sendEventForVirtualView(i6, 8);
        return true;
    }

    public final boolean sendEventForVirtualView(int i6, int i10) {
        ViewParent parent;
        if (i6 == Integer.MIN_VALUE || !this.mManager.isEnabled() || (parent = this.mHost.getParent()) == null) {
            return false;
        }
        return parent.requestSendAccessibilityEvent(this.mHost, a(i6, i10));
    }

    public final void invalidateVirtualView(int i6, int i10) {
        ViewParent parent;
        if (i6 == Integer.MIN_VALUE || !this.mManager.isEnabled() || (parent = this.mHost.getParent()) == null) {
            return;
        }
        AccessibilityEvent accessibilityEventA = a(i6, ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
        z0.b.b(accessibilityEventA, i10);
        parent.requestSendAccessibilityEvent(this.mHost, accessibilityEventA);
    }
}
