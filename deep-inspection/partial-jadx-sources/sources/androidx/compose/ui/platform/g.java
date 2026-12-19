package androidx.compose.ui.platform;

import android.content.Context;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class g extends ViewGroup {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap f1450e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f1451h;

    public g(Context context) {
        super(context);
        setClipChildren(false);
        this.f1450e = new HashMap();
        this.f1451h = new HashMap();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        return true;
    }

    public final HashMap<Object, y.a> getHolderToLayoutNode() {
        return this.f1450e;
    }

    public final HashMap<y.a, Object> getLayoutNodeToHolder() {
        return this.f1451h;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final /* bridge */ /* synthetic */ ViewParent invalidateChildInParent(int[] iArr, Rect rect) {
        return null;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onDescendantInvalidated(View view, View view2) {
        gi.k.m(view, "child");
        gi.k.m(view2, "target");
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        Set setKeySet = this.f1450e.keySet();
        gi.k.l(setKeySet, "holderToLayoutNode.keys");
        Iterator it = setKeySet.iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        if (!(View.MeasureSpec.getMode(i6) == 1073741824)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        if (!(View.MeasureSpec.getMode(i10) == 1073741824)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        setMeasuredDimension(View.MeasureSpec.getSize(i6), View.MeasureSpec.getSize(i10));
        Set setKeySet = this.f1450e.keySet();
        gi.k.l(setKeySet, "holderToLayoutNode.keys");
        Iterator it = setKeySet.iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
    }

    @Override // android.view.View, android.view.ViewParent
    public final void requestLayout() {
        cleanupLayoutState(this);
        int childCount = getChildCount();
        if (childCount <= 0) {
            return;
        }
        int i6 = 0;
        while (true) {
            int i10 = i6 + 1;
            View childAt = getChildAt(i6);
            android.support.v4.media.e.w(this.f1450e.get(childAt));
            childAt.isLayoutRequested();
            if (i10 >= childCount) {
                return;
            } else {
                i6 = i10;
            }
        }
    }
}
