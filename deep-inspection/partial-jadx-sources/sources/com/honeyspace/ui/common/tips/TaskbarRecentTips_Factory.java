package com.honeyspace.ui.common.tips;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarRecentTips_Factory implements Factory<TaskbarRecentTips> {
    private final Provider<Context> contextProvider;

    public TaskbarRecentTips_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static TaskbarRecentTips_Factory create(Provider<Context> provider) {
        return new TaskbarRecentTips_Factory(provider);
    }

    public static TaskbarRecentTips newInstance(Context context) {
        return new TaskbarRecentTips(context);
    }

    @Override // javax.inject.Provider
    public TaskbarRecentTips get() {
        return newInstance(this.contextProvider.get());
    }
}
