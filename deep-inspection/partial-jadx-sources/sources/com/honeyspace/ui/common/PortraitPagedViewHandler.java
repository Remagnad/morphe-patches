package com.honeyspace.ui.common;

import android.graphics.Rect;
import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class PortraitPagedViewHandler {

    public static final class ChildBounds {
        private final int childPrimaryEnd;
        private final int childSecondaryEnd;
        private final int primaryDimension;
        private final int secondaryDimension;

        public ChildBounds(int i6, int i10, int i11, int i12) {
            this.primaryDimension = i6;
            this.secondaryDimension = i10;
            this.childPrimaryEnd = i11;
            this.childSecondaryEnd = i12;
        }

        public final int getChildPrimaryEnd() {
            return this.childPrimaryEnd;
        }

        public final int getChildSecondaryEnd() {
            return this.childSecondaryEnd;
        }

        public final int getPrimaryDimension() {
            return this.primaryDimension;
        }

        public final int getSecondaryDimension() {
            return this.secondaryDimension;
        }
    }

    public int getCenterForPage(View view, Rect rect) {
        k.m(view, "view");
        k.m(rect, "insets");
        return ((view.getMeasuredHeight() + view.getPaddingTop()) - view.getPaddingBottom()) / 2;
    }

    public final ChildBounds getChildBounds(View view, int i6, int i10, boolean z2) {
        k.m(view, "child");
        int width = view.getWidth();
        int i11 = i6 + width;
        int height = view.getHeight();
        int i12 = i10 - (height / 2);
        if (z2) {
            view.layout(i6, i12, i11, i12 + height);
        }
        return new ChildBounds(width, height, i11, i12);
    }

    public final int getChildStart(View view) {
        k.m(view, "view");
        return view.getLeft();
    }

    public final int getPrimaryScroll(View view) {
        k.m(view, "view");
        return view.getScrollX();
    }

    public int getScrollOffsetEnd(View view, Rect rect) {
        k.m(view, "view");
        k.m(rect, "insets");
        return view.getWidth() - view.getPaddingRight();
    }

    public int getScrollOffsetStart(View view, Rect rect) {
        k.m(view, "view");
        k.m(rect, "insets");
        return view.getPaddingLeft();
    }
}
