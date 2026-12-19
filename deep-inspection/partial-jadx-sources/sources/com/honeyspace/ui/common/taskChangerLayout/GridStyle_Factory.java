package com.honeyspace.ui.common.taskChangerLayout;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public final class GridStyle_Factory implements Factory<GridStyle> {

    public static final class InstanceHolder {
        private static final GridStyle_Factory INSTANCE = new GridStyle_Factory();

        private InstanceHolder() {
        }
    }

    public static GridStyle_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static GridStyle newInstance() {
        return new GridStyle();
    }

    @Override // javax.inject.Provider
    public GridStyle get() {
        return newInstance();
    }
}
