package com.android.systemui.plugins;

import com.android.systemui.plugins.annotations.ProvidesInterface;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(action = "com.android.systemui.action.PLUGIN_CLOCK_PROVIDER", version = 1)
public interface ClockProviderPlugin extends Plugin, ClockProvider {
    public static final String ACTION = "com.android.systemui.action.PLUGIN_CLOCK_PROVIDER";
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int VERSION = 1;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final String ACTION = "com.android.systemui.action.PLUGIN_CLOCK_PROVIDER";
        public static final int VERSION = 1;

        private Companion() {
        }
    }

    public static final class DefaultImpls {
        public static ClockController createClock(ClockProviderPlugin clockProviderPlugin, String str) {
            k.m(str, "id");
            return ClockProvider.DefaultImpls.createClock(clockProviderPlugin, str);
        }
    }
}
