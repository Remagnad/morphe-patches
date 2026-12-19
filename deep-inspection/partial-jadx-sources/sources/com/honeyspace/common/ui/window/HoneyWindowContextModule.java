package com.honeyspace.common.ui.window;

import android.content.Context;
import dagger.Module;
import dagger.Provides;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
@Module
public final class HoneyWindowContextModule {
    public static final HoneyWindowContextModule INSTANCE = new HoneyWindowContextModule();

    private HoneyWindowContextModule() {
    }

    @Provides
    public final Context provideWindowContext(Context context) {
        k.m(context, "context");
        Context contextCreateWindowContext = context.createWindowContext(PanelWindow.DEFAULT_TYPE, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…           null\n        )");
        return contextCreateWindowContext;
    }
}
