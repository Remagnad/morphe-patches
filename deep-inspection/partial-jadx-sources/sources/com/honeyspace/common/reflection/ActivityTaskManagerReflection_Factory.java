package com.honeyspace.common.reflection;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class ActivityTaskManagerReflection_Factory implements Factory<ActivityTaskManagerReflection> {
    private final Provider<Context> contextProvider;

    public ActivityTaskManagerReflection_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static ActivityTaskManagerReflection_Factory create(Provider<Context> provider) {
        return new ActivityTaskManagerReflection_Factory(provider);
    }

    public static ActivityTaskManagerReflection newInstance(Context context) {
        return new ActivityTaskManagerReflection(context);
    }

    @Override // javax.inject.Provider
    public ActivityTaskManagerReflection get() {
        return newInstance(this.contextProvider.get());
    }
}
