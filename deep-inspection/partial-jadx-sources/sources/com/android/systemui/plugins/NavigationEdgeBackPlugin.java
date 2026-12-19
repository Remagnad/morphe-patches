package com.android.systemui.plugins;

import android.graphics.Point;
import android.view.MotionEvent;
import android.view.WindowManager;
import com.android.systemui.plugins.annotations.ProvidesInterface;
import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(action = NavigationEdgeBackPlugin.ACTION, version = 1)
public interface NavigationEdgeBackPlugin extends Plugin {
    public static final String ACTION = "com.android.systemui.action.PLUGIN_NAVIGATION_EDGE_BACK_ACTION";
    public static final int VERSION = 1;

    public interface BackCallback {
        void cancelBack();

        void setTriggerBack(boolean z2);

        void triggerBack();
    }

    void dump(PrintWriter printWriter);

    void onMotionEvent(MotionEvent motionEvent);

    void setBackCallback(BackCallback backCallback);

    void setDisplaySize(Point point);

    void setInsets(int i6, int i10);

    void setIsLeftPanel(boolean z2);

    void setLayoutParams(WindowManager.LayoutParams layoutParams);

    default void updateActiveIndicatorSpringParams(float f10, float f11) {
    }

    default void updateBackPanelColor(int i6, int i10, int i11, int i12) {
    }
}
