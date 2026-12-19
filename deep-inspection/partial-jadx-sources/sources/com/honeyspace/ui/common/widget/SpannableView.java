package com.honeyspace.ui.common.widget;

import android.view.View;
import java.util.ArrayList;
import um.g;

/* JADX INFO: loaded from: classes2.dex */
public interface SpannableView {

    public static final class DefaultImpls {
        public static ArrayList<Integer> getSmartSuggestionWidgetIds(SpannableView spannableView) {
            return new ArrayList<>();
        }

        public static boolean isHorizontallyResizable(SpannableView spannableView, int i6) {
            return false;
        }

        public static boolean isVerticallyResizable(SpannableView spannableView, int i6) {
            return false;
        }

        public static void reinflateChildrenWidgets(SpannableView spannableView) {
        }

        public static void setUpChildrenWidgetsForWallpaperPreview(SpannableView spannableView) {
        }
    }

    int getMaxSpanX();

    int getMaxSpanY();

    int getMinSpanX();

    int getMinSpanY();

    ArrayList<Integer> getSmartSuggestionWidgetIds();

    View getView();

    boolean isHorizontallyResizable(int i6);

    boolean isVerticallyResizable(int i6);

    void reinflateChildrenWidgets();

    void setUpChildrenWidgetsForWallpaperPreview();

    void updateWidgetSize(int i6, int i10, g gVar);
}
