package com.honeyspace.sdk.source.entity;

/* JADX INFO: loaded from: classes.dex */
public interface StackedWidgetItem extends BaseItem, SpannableItem {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int STACKED_WIDGET_AUTO_ROTATION_OFF = 0;
    public static final int STACKED_WIDGET_AUTO_ROTATION_ON = 1;
    public static final int STACKED_WIDGET_MAX_ITEM_COUNT = 7;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final int STACKED_WIDGET_AUTO_ROTATION_OFF = 0;
        public static final int STACKED_WIDGET_AUTO_ROTATION_ON = 1;
        public static final int STACKED_WIDGET_MAX_ITEM_COUNT = 7;

        private Companion() {
        }
    }

    String getComponent();

    int getCurrentPage();

    int getCurrentPageWidgetId();

    int getRestored();

    void setComponent(String str);

    void setCurrentPage(int i6);

    void setCurrentPageWidgetId(int i6);
}
