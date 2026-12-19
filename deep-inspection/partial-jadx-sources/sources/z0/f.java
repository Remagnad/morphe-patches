package z0;

import android.R;
import android.view.accessibility.AccessibilityNodeInfo;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final f f26190e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final f f26191f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final f f26192g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final f f26193h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final f f26194i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final f f26195j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final f f26196k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final f f26197l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f26198a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f26199b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Class f26200c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final u f26201d;

    static {
        new f(1, (String) null);
        new f(2, (String) null);
        new f(4, (String) null);
        new f(8, (String) null);
        f26190e = new f(16, (String) null);
        new f(32, (String) null);
        new f(64, (String) null);
        new f(128, (String) null);
        new f(256, n.class);
        new f(AppTransitionParams.TransitionParams.FLAG_ALPHA, n.class);
        new f(1024, o.class);
        new f(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION, o.class);
        f26191f = new f(AppTransitionParams.TransitionParams.FLAG_SCALE, (String) null);
        f26192g = new f(AppTransitionParams.TransitionParams.FLAG_CROP, (String) null);
        new f(AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON, (String) null);
        new f(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM, (String) null);
        new f(AppTransitionParams.TransitionParams.FLAG_WIDGET, (String) null);
        new f(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND, s.class);
        f26193h = new f(262144, (String) null);
        f26194i = new f(AppTransitionParams.TransitionParams.FLAG_DY, (String) null);
        f26195j = new f(AppTransitionParams.TransitionParams.FLAG_WIDTH, (String) null);
        new f(2097152, t.class);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SHOW_ON_SCREEN, R.id.accessibilityActionShowOnScreen, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_TO_POSITION, R.id.accessibilityActionScrollToPosition, null, null, q.class);
        f26196k = new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_UP, R.id.accessibilityActionScrollUp, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_LEFT, R.id.accessibilityActionScrollLeft, null, null, null);
        f26197l = new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_DOWN, R.id.accessibilityActionScrollDown, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_RIGHT, R.id.accessibilityActionScrollRight, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_UP, R.id.accessibilityActionPageUp, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_DOWN, R.id.accessibilityActionPageDown, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_LEFT, R.id.accessibilityActionPageLeft, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_RIGHT, R.id.accessibilityActionPageRight, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_CONTEXT_CLICK, R.id.accessibilityActionContextClick, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS, R.id.accessibilityActionSetProgress, null, null, r.class);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_MOVE_WINDOW, R.id.accessibilityActionMoveWindow, null, null, p.class);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SHOW_TOOLTIP, R.id.accessibilityActionShowTooltip, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_HIDE_TOOLTIP, R.id.accessibilityActionHideTooltip, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_PRESS_AND_HOLD, R.id.accessibilityActionPressAndHold, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_IME_ENTER, R.id.accessibilityActionImeEnter, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_DRAG_START, R.id.accessibilityActionDragStart, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_DRAG_DROP, R.id.accessibilityActionDragDrop, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_DRAG_CANCEL, R.id.accessibilityActionDragCancel, null, null, null);
        new f(AccessibilityNodeInfo.AccessibilityAction.ACTION_SHOW_TEXT_SUGGESTIONS, R.id.accessibilityActionShowTextSuggestions, null, null, null);
    }

    public f(int i6, String str) {
        this(null, i6, str, null, null);
    }

    public final int a() {
        return ((AccessibilityNodeInfo.AccessibilityAction) this.f26198a).getId();
    }

    public final boolean equals(Object obj) {
        if (obj == null || !(obj instanceof f)) {
            return false;
        }
        Object obj2 = ((f) obj).f26198a;
        Object obj3 = this.f26198a;
        if (obj3 == null) {
            return obj2 == null;
        }
        return obj3.equals(obj2);
    }

    public final int hashCode() {
        Object obj = this.f26198a;
        if (obj != null) {
            return obj.hashCode();
        }
        return 0;
    }

    public f(int i6, Class cls) {
        this(null, i6, null, null, cls);
    }

    public f(Object obj, int i6, String str, u uVar, Class cls) {
        this.f26199b = i6;
        this.f26201d = uVar;
        if (obj == null) {
            this.f26198a = new AccessibilityNodeInfo.AccessibilityAction(i6, str);
        } else {
            this.f26198a = obj;
        }
        this.f26200c = cls;
    }
}
