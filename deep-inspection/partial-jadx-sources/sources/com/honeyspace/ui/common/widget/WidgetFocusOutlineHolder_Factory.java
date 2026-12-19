package com.honeyspace.ui.common.widget;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetFocusOutlineHolder_Factory implements Factory<WidgetFocusOutlineHolder> {

    public static final class InstanceHolder {
        private static final WidgetFocusOutlineHolder_Factory INSTANCE = new WidgetFocusOutlineHolder_Factory();

        private InstanceHolder() {
        }
    }

    public static WidgetFocusOutlineHolder_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static WidgetFocusOutlineHolder newInstance() {
        return new WidgetFocusOutlineHolder();
    }

    @Override // javax.inject.Provider
    public WidgetFocusOutlineHolder get() {
        return newInstance();
    }
}
