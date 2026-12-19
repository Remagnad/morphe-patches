package com.honeyspace.ui.common.taskChangerLayout;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public final class SlimStyle_Factory implements Factory<SlimStyle> {

    public static final class InstanceHolder {
        private static final SlimStyle_Factory INSTANCE = new SlimStyle_Factory();

        private InstanceHolder() {
        }
    }

    public static SlimStyle_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static SlimStyle newInstance() {
        return new SlimStyle();
    }

    @Override // javax.inject.Provider
    public SlimStyle get() {
        return newInstance();
    }
}
