package com.honeyspace.gesture.keyinject;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes.dex */
public final class KeyInjectorImpl_Factory implements Factory<KeyInjectorImpl> {

    public static final class InstanceHolder {
        private static final KeyInjectorImpl_Factory INSTANCE = new KeyInjectorImpl_Factory();

        private InstanceHolder() {
        }
    }

    public static KeyInjectorImpl_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static KeyInjectorImpl newInstance() {
        return new KeyInjectorImpl();
    }

    @Override // javax.inject.Provider
    public KeyInjectorImpl get() {
        return newInstance();
    }
}
