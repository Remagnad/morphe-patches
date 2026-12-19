package com.samsung.app.honeyspace.edge.appsedge.data.entity;

import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public final class ItemFactory_Factory implements Factory<ItemFactory> {

    public static final class InstanceHolder {
        private static final ItemFactory_Factory INSTANCE = new ItemFactory_Factory();

        private InstanceHolder() {
        }
    }

    public static ItemFactory_Factory create() {
        return InstanceHolder.INSTANCE;
    }

    public static ItemFactory newInstance() {
        return new ItemFactory();
    }

    @Override // javax.inject.Provider
    public ItemFactory get() {
        return newInstance();
    }
}
