package com.honeyspace.ui.common.widget;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public interface WidgetDropAcceptable {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int STACKED_WIDGET_TYPE = 1;
    public static final int WIDGET_TYPE = 0;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final int STACKED_WIDGET_TYPE = 1;
        public static final int WIDGET_TYPE = 0;

        private Companion() {
        }
    }

    public static final class DefaultImpls {
        public static boolean isDropAcceptable(WidgetDropAcceptable widgetDropAcceptable) {
            return true;
        }
    }

    int getContainerId();

    int getDropTargetType();

    View getView();

    boolean isDropAcceptable();
}
