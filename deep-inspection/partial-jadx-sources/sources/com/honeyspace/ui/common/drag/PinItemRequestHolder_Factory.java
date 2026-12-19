package com.honeyspace.ui.common.drag;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public final class PinItemRequestHolder_Factory implements Factory<PinItemRequestHolder> {

    public static final class InstanceHolder {
        private static final PinItemRequestHolder_Factory INSTANCE = new PinItemRequestHolder_Factory();

        private InstanceHolder() {
        }
    }

    public static PinItemRequestHolder_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static PinItemRequestHolder newInstance() {
        return new PinItemRequestHolder();
    }

    @Override // javax.inject.Provider
    public PinItemRequestHolder get() {
        return newInstance();
    }
}
