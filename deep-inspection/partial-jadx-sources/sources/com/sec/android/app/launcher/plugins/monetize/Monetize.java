package com.sec.android.app.launcher.plugins.monetize;

import android.view.View;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.Dependencies;
import com.sec.android.app.launcher.plugins.annotations.DependsOn;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = Monetize.ACTION, version = 1)
@Dependencies({@DependsOn(target = Callback.class), @DependsOn(target = PagedViewListener.class)})
public interface Monetize extends Plugin {
    public static final String ACTION = "com.android.systemui.action.MONETIZE";
    public static final int VERSION = 1;

    @ProvidesInterface(version = 2)
    public interface Callback {
        public static final int VERSION = 2;

        void setEnabled(boolean z2);

        void showBadge(boolean z2);
    }

    @ProvidesInterface(version = 1)
    public interface PagedViewListener {
        public static final int VERSION = 1;

        void addPage(View view, int i6);

        void deletePage(int i6);

        int getPageCount();

        void hidePageIndicator(boolean z2);

        void setFullScreen(boolean z2);

        void showBadge(boolean z2);
    }

    boolean onBackPressed();

    void onInitialize(View view);

    void onListenerConnected(PagedViewListener pagedViewListener);

    void onListenerDisconnected(boolean z2);

    default void onPageEndTransition(int i6) {
    }

    void onVisibilityChanged(boolean z2);

    void setPluginCallback(Callback callback);

    void startMonetize();

    void stopMonetize();
}
