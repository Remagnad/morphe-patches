package com.honeyspace.sdk.transition;

import android.R;
import android.view.View;
import android.view.ViewGroup;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import k9.a;

/* JADX INFO: loaded from: classes.dex */
public interface AnimatableWidgetView extends SearchableView {

    public static final class DefaultImpls {
        private static void accumulateViewsWithId(AnimatableWidgetView animatableWidgetView, View view, int i6, ArrayList<View> arrayList) {
            if (view.getId() == i6) {
                arrayList.add(view);
            } else if (view instanceof ViewGroup) {
                Iterator it = a.B((ViewGroup) view).iterator();
                while (it.hasNext()) {
                    accumulateViewsWithId(animatableWidgetView, (View) it.next(), i6, arrayList);
                }
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static View findBackground(AnimatableWidgetView animatableWidgetView) {
            k.k(animatableWidgetView, "null cannot be cast to non-null type android.view.View");
            View view = (View) animatableWidgetView;
            List<View> listFindViewsWithId = findViewsWithId(animatableWidgetView, view, R.id.background);
            if (!animatableWidgetView.isStackedWidget() && listFindViewsWithId.size() == 1) {
                return listFindViewsWithId.get(0);
            }
            ViewGroup viewGroup = (ViewGroup) animatableWidgetView;
            if (viewGroup.getChildCount() <= 0) {
                return view;
            }
            View childAt = viewGroup.getChildAt(0);
            k.l(childAt, "this.getChildAt(0)");
            return findUndefinedBackground(animatableWidgetView, childAt);
        }

        private static View findUndefinedBackground(AnimatableWidgetView animatableWidgetView, View view) {
            View view2 = null;
            if (view.getVisibility() != 0) {
                return null;
            }
            if (isViewVisible(animatableWidgetView, view)) {
                return view;
            }
            if (view instanceof ViewGroup) {
                Iterator it = a.B((ViewGroup) view).iterator();
                while (it.hasNext()) {
                    View viewFindUndefinedBackground = findUndefinedBackground(animatableWidgetView, (View) it.next());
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

        private static List<View> findViewsWithId(AnimatableWidgetView animatableWidgetView, View view, int i6) {
            ArrayList arrayList = new ArrayList();
            accumulateViewsWithId(animatableWidgetView, view, i6, arrayList);
            return arrayList;
        }

        private static boolean isViewVisible(AnimatableWidgetView animatableWidgetView, View view) {
            if (view.getVisibility() != 0) {
                return false;
            }
            return (view.willNotDraw() && view.getForeground() == null && view.getBackground() == null) ? false : true;
        }
    }

    void beginDeferringUpdates();

    void endDeferringUpdates();

    View findBackground();

    float getEnforcedCornerRadius();

    float getScaleToResize();

    boolean hasEnforcedCornerRadius();

    boolean isStackedWidget();
}
