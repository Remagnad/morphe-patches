package com.android.systemui.plugins.qs;

import android.view.View;
import com.android.systemui.plugins.FragmentBase;
import com.android.systemui.plugins.annotations.DependsOn;
import com.android.systemui.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(action = QS.ACTION, version = 15)
@DependsOn(target = HeightListener.class)
public interface QS extends FragmentBase {
    public static final String ACTION = "com.android.systemui.action.PLUGIN_QS";
    public static final String TAG = "QS";
    public static final int VERSION = 15;

    @ProvidesInterface(version = 1)
    public interface HeightListener {
        public static final int VERSION = 1;

        void onQsHeightChanged();
    }

    @ProvidesInterface(version = 1)
    public interface ScrollListener {
        public static final int VERSION = 1;

        void onQsPanelScrollChanged(int i6);
    }

    void animateHeaderSlidingOut();

    void closeCustomizer();

    void closeDetail();

    default boolean disallowPanelTouches() {
        return isShowingDetail();
    }

    int getDesiredHeight();

    View getHeader();

    int getHeightDiff();

    int getQsMinExpansionHeight();

    void hideImmediately();

    boolean isCustomizing();

    default boolean isFullyCollapsed() {
        return true;
    }

    boolean isShowingDetail();

    void notifyCustomizeChanged();

    void setCollapseExpandAction(Runnable runnable);

    default void setCollapsedMediaVisibilityChangedListener(Consumer<Boolean> consumer) {
    }

    void setContainerController(QSContainerController qSContainerController);

    void setExpanded(boolean z2);

    void setFancyClipping(int i6, int i10, int i11, int i12, int i13, boolean z2, boolean z3);

    default void setHasNotifications(boolean z2) {
    }

    void setHeaderClickable(boolean z2);

    void setHeaderListening(boolean z2);

    void setHeightOverride(int i6);

    void setInSplitShade(boolean z2);

    void setIsNotificationPanelFullWidth(boolean z2);

    void setListening(boolean z2);

    default void setOverScrollAmount(int i6) {
    }

    void setOverscrolling(boolean z2);

    void setPanelView(HeightListener heightListener);

    void setQsExpansion(float f10, float f11, float f12, float f13);

    void setQsVisible(boolean z2);

    default void setScrollListener(ScrollListener scrollListener) {
    }

    default void setTransitionToFullShadeProgress(boolean z2, float f10, float f11) {
    }
}
