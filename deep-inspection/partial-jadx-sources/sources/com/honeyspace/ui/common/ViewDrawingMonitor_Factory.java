package com.honeyspace.ui.common;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public final class ViewDrawingMonitor_Factory implements Factory<ViewDrawingMonitor> {

    public static final class InstanceHolder {
        private static final ViewDrawingMonitor_Factory INSTANCE = new ViewDrawingMonitor_Factory();

        private InstanceHolder() {
        }
    }

    public static ViewDrawingMonitor_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static ViewDrawingMonitor newInstance() {
        return new ViewDrawingMonitor();
    }

    @Override // javax.inject.Provider
    public ViewDrawingMonitor get() {
        return newInstance();
    }
}
