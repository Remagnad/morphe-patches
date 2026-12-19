package j3;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f14719e = new Rect();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f14720h;

    public a(h hVar) {
        this.f14720h = hVar;
    }

    @Override // y0.c
    public final void onInitializeAccessibilityEvent(View view, AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(view, accessibilityEvent);
        accessibilityEvent.setClassName("androidx.slidingpanelayout.widget.SlidingPaneLayout");
    }

    @Override // y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        AccessibilityNodeInfo accessibilityNodeInfo = gVar.f26202a;
        AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain(accessibilityNodeInfo);
        super.onInitializeAccessibilityNodeInfo(view, new z0.g(accessibilityNodeInfoObtain));
        Rect rect = this.f14719e;
        accessibilityNodeInfoObtain.getBoundsInScreen(rect);
        accessibilityNodeInfo.setBoundsInScreen(rect);
        accessibilityNodeInfo.setVisibleToUser(accessibilityNodeInfoObtain.isVisibleToUser());
        accessibilityNodeInfo.setPackageName(accessibilityNodeInfoObtain.getPackageName());
        gVar.h(accessibilityNodeInfoObtain.getClassName());
        gVar.k(accessibilityNodeInfoObtain.getContentDescription());
        accessibilityNodeInfo.setEnabled(accessibilityNodeInfoObtain.isEnabled());
        gVar.i(accessibilityNodeInfoObtain.isClickable());
        accessibilityNodeInfo.setFocusable(accessibilityNodeInfoObtain.isFocusable());
        accessibilityNodeInfo.setFocused(accessibilityNodeInfoObtain.isFocused());
        accessibilityNodeInfo.setAccessibilityFocused(accessibilityNodeInfoObtain.isAccessibilityFocused());
        accessibilityNodeInfo.setSelected(accessibilityNodeInfoObtain.isSelected());
        accessibilityNodeInfo.setLongClickable(accessibilityNodeInfoObtain.isLongClickable());
        gVar.a(accessibilityNodeInfoObtain.getActions());
        accessibilityNodeInfo.setMovementGranularities(accessibilityNodeInfoObtain.getMovementGranularities());
        accessibilityNodeInfoObtain.recycle();
        gVar.h("androidx.slidingpanelayout.widget.SlidingPaneLayout");
        gVar.f26204c = -1;
        accessibilityNodeInfo.setSource(view);
        WeakHashMap weakHashMap = y0.f25901a;
        Object objF = k0.f(view);
        if (objF instanceof View) {
            gVar.f26203b = -1;
            accessibilityNodeInfo.setParent((View) objF);
        }
        h hVar = this.f14720h;
        int childCount = hVar.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = hVar.getChildAt(i6);
            if (!hVar.c(childAt) && childAt.getVisibility() == 0) {
                k0.s(childAt, 1);
                accessibilityNodeInfo.addChild(childAt);
            }
        }
    }

    @Override // y0.c
    public final boolean onRequestSendAccessibilityEvent(ViewGroup viewGroup, View view, AccessibilityEvent accessibilityEvent) {
        h hVar = this.f14720h;
        int dimensionPixelSize = hVar.getResources().getDimensionPixelSize(R.dimen.sesl_sliding_pane_contents_drag_width_default);
        boolean z2 = true;
        if (hVar.f14748n != 0.0f || hVar.K >= dimensionPixelSize) {
            WeakHashMap weakHashMap = y0.f25901a;
            k0.s(view, 1);
        } else {
            View view2 = hVar.T;
            if (view != view2) {
                if (!(view2 instanceof ViewGroup)) {
                    z2 = false;
                    break;
                }
                ViewGroup viewGroup2 = (ViewGroup) view2;
                int childCount = viewGroup2.getChildCount();
                int i6 = 0;
                while (true) {
                    if (i6 >= childCount) {
                        z2 = false;
                        break;
                    }
                    if (view == viewGroup2.getChildAt(i6)) {
                        break;
                    }
                    i6++;
                }
            }
            if (z2) {
                WeakHashMap weakHashMap2 = y0.f25901a;
                k0.s(view, 4);
            }
        }
        if (hVar.c(view)) {
            return false;
        }
        return super.onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent);
    }
}
