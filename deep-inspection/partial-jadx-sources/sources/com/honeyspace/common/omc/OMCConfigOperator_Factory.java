package com.honeyspace.common.omc;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes.dex */
public final class OMCConfigOperator_Factory implements Factory<OMCConfigOperator> {

    public static final class InstanceHolder {
        private static final OMCConfigOperator_Factory INSTANCE = new OMCConfigOperator_Factory();

        private InstanceHolder() {
        }
    }

    public static OMCConfigOperator_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static OMCConfigOperator newInstance() {
        return new OMCConfigOperator();
    }

    @Override // javax.inject.Provider
    public OMCConfigOperator get() {
        return newInstance();
    }
}
