package com.honeyspace.ui.common.widget;

import android.R;
import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class RoundedCornerEnforcement {
    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final void accumulateViewsWithId(View view, int i6, List<View> list) {
            if (view.getId() == i6) {
                list.add(view);
                return;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i10 = 0; i10 < childCount; i10++) {
                    View childAt = viewGroup.getChildAt(i10);
                    k.l(childAt, "view.getChildAt(i)");
                    accumulateViewsWithId(childAt, i6, list);
                }
            }
        }

        private final View findUndefinedBackground(View view) {
            View view2 = null;
            if (view.getVisibility() != 0) {
                return null;
            }
            if (isViewVisible(view)) {
                return view;
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                int childCount = viewGroup.getChildCount();
                for (int i6 = 0; i6 < childCount; i6++) {
                    View childAt = viewGroup.getChildAt(i6);
                    k.l(childAt, "current.getChildAt(i)");
                    View viewFindUndefinedBackground = findUndefinedBackground(childAt);
                    if (viewFindUndefinedBackground != null) {
                        if (view2 != null) {
                            return view;
                        }
                        view2 = viewFindUndefinedBackground;
                    }
                }
            }
            return view2;
        }

        private final List<View> findViewsWithId(View view, int i6) {
            ArrayList arrayList = new ArrayList();
            accumulateViewsWithId(view, i6, arrayList);
            return arrayList;
        }

        private final boolean isViewVisible(View view) {
            if (view.getVisibility() != 0) {
                return false;
            }
            return (view.willNotDraw() && view.getForeground() == null && view.getBackground() == null) ? false : true;
        }

        public final float computeEnforcedRadius(Context context) {
            k.m(context, "context");
            return context.getResources().getDimension(R.dimen.system_app_widget_inner_radius);
        }

        public final void computeRoundedRectangle(View view, View view2, Rect rect) {
            k.m(view, "appWidget");
            k.m(view2, "background");
            k.m(rect, "outRect");
            rect.left = 0;
            rect.right = view2.getWidth();
            rect.top = 0;
            rect.bottom = view2.getHeight();
            while (view2 != view) {
                rect.offset(view2.getLeft(), view2.getTop());
                Object parent = view2.getParent();
                k.k(parent, "null cannot be cast to non-null type android.view.View");
                view2 = (View) parent;
            }
        }

        public final View findBackground(View view) {
            k.m(view, "appWidget");
            List<View> listFindViewsWithId = findViewsWithId(view, R.id.background);
            if (listFindViewsWithId.size() == 1) {
                return listFindViewsWithId.get(0);
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                if (viewGroup.getChildCount() > 0) {
                    View childAt = viewGroup.getChildAt(0);
                    k.l(childAt, "appWidget.getChildAt(0)");
                    return findUndefinedBackground(childAt);
                }
            }
            return view;
        }

        public final boolean hasAppWidgetOptedOut(View view) {
            k.m(view, "background");
            return view.getId() == 16908288 && view.getClipToOutline();
        }
    }
}
