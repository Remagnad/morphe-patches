package com.honeyspace.ui.common.intelligentPlatform;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class SmartSuggestionsHelper_Factory implements Factory<SmartSuggestionsHelper> {
    private final Provider<Context> contextProvider;

    public SmartSuggestionsHelper_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static SmartSuggestionsHelper_Factory create(Provider<Context> provider) {
        return new SmartSuggestionsHelper_Factory(provider);
    }

    public static SmartSuggestionsHelper newInstance(Context context) {
        return new SmartSuggestionsHelper(context);
    }

    @Override // javax.inject.Provider
    public SmartSuggestionsHelper get() {
        return newInstance(this.contextProvider.get());
    }
}
