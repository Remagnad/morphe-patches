package com.honeyspace.ui.common.util;

import android.graphics.Rect;
import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class CoordinateSystem {
    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        private final float getDescendantCoordRelativeToAncestor(View view, View view2, float[] fArr) {
            float scaleX = 1.0f;
            View view3 = view;
            while (view3 != view2 && view3 != null) {
                if (view3 != view) {
                    offsetPoints(fArr, -view3.getScrollX(), -view3.getScrollY());
                }
                view3.getMatrix().mapPoints(fArr);
                offsetPoints(fArr, view3.getLeft(), view3.getTop());
                scaleX *= view3.getScaleX();
                if (view3.getParent() instanceof View) {
                    Object parent = view3.getParent();
                    k.k(parent, "null cannot be cast to non-null type android.view.View");
                    view3 = (View) parent;
                } else {
                    view3 = null;
                }
            }
            return scaleX;
        }

        private final void offsetPoints(float[] fArr, float f10, float f11) {
            for (int i6 = 0; i6 < fArr.length; i6 += 2) {
                fArr[i6] = fArr[i6] + f10;
                int i10 = i6 + 1;
                fArr[i10] = fArr[i10] + f11;
            }
        }

        public final Rect getDescendantRectRelativeToSelf(View view, float[] fArr, View view2) {
            k.m(view, "descendant");
            k.m(fArr, "boundOnDescendant");
            k.m(view2, "rootView");
            getDescendantCoordRelativeToAncestor(view, view2, fArr);
            Rect rect = new Rect();
            rect.left = tm.a.m0(Math.min(fArr[0], fArr[2]));
            rect.top = tm.a.m0(Math.min(fArr[1], fArr[3]));
            rect.right = tm.a.m0(Math.max(fArr[0], fArr[2]));
            rect.bottom = tm.a.m0(Math.max(fArr[1], fArr[3]));
            return rect;
        }
    }
}
