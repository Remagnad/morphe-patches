package com.sec.android.app.launcher.plugins.pageindicator;

import android.graphics.Canvas;
import android.util.Pair;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.Observable;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = PageIndicatorDelegate.ACTION, version = 1)
public interface PageIndicatorDelegate extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.PLUGIN_PAGE_INIDCATOR";
    public static final int VERSION = 1;

    public interface MarkerClickListener {
        void onMarkerClick(int i6);
    }

    default void changeIndicatorColorForExternal(boolean z2) {
    }

    default void deviceProfileChanged() {
    }

    default View getPlusPageMarker() {
        return null;
    }

    default View getZeroPageMarker() {
        return null;
    }

    default void hideCustomMarker(int i6) {
    }

    default boolean isNotFolderPageIndicatorInFolderState() {
        return false;
    }

    default void onDraw(Canvas canvas) {
    }

    default Pair<Integer, Integer> onMeasure(int i6, int i10) {
        return null;
    }

    default void pauseAnimations() {
    }

    void setActiveMarker(int i6);

    default void setHomeMarker(int i6) {
    }

    default void setMarkerClickListener(MarkerClickListener markerClickListener) {
    }

    void setMarkersCount(int i6);

    default void setMarkersCountWithAnimation(int i6) {
    }

    default void setPageIndicatorBorderView(ImageView imageView) {
    }

    default void setPageIndicatorBorderVisibility(int i6) {
    }

    default void setPageIndicatorView(LinearLayout linearLayout) {
    }

    default void setPageIndicatorViewGravity(int i6) {
    }

    default void setScroll(int i6, int i10) {
    }

    default void setShouldAutoHide(boolean z2) {
    }

    default void setState(int i6) {
    }

    default void setZeroPageContentDescription() {
    }

    default void setup(View view, boolean z2, Consumer<Boolean> consumer) {
    }

    default void showCustomMarker(int i6) {
    }

    default void skipAnimationsToEnd() {
    }

    default void update(Observable observable, Object obj) {
    }

    default void updateStackedWidgetIndicatorSize(boolean z2) {
    }

    default void hideCustomMarker(View view) {
    }

    default void showCustomMarker(View view) {
    }
}
