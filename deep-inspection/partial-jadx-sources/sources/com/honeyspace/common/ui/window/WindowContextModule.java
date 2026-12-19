package com.honeyspace.common.ui.window;

import android.content.Context;
import android.os.Trace;
import android.view.Display;
import com.honeyspace.common.utils.DisplayHelper;
import dagger.Module;
import dagger.Provides;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
@Module
public final class WindowContextModule {
    public static final WindowContextModule INSTANCE = new WindowContextModule();

    private WindowContextModule() {
    }

    @Provides
    public final Context provideDesktopDisplayContext(@ApplicationContext Context context, DisplayHelper displayHelper) {
        k.m(context, "context");
        k.m(displayHelper, "displayHelper");
        Display classicDexDisplay = displayHelper.getClassicDexDisplay();
        if (classicDexDisplay == null) {
            throw new IllegalStateException("Cannot find desktop display".toString());
        }
        Context contextCreateDisplayContext = context.createDisplayContext(classicDexDisplay);
        k.l(contextCreateDisplayContext, "context.createDisplayContext(desktopDisplay)");
        return contextCreateDisplayContext;
    }

    @Provides
    public final Context provideDesktopWindowContext(Context context) {
        k.m(context, "context");
        Context contextCreateWindowContext = context.createWindowContext(PanelWindow.DEFAULT_TYPE, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…           null\n        )");
        return contextCreateWindowContext;
    }

    @Provides
    public final Context provideFocusedDisplayContext(@ApplicationContext Context context, DisplayHelper displayHelper) {
        k.m(context, "context");
        k.m(displayHelper, "displayHelper");
        try {
            Trace.beginSection("provideFocusedDisplayContext");
            Context contextCreateDisplayContext = context.createDisplayContext(displayHelper.getFocusedDisplay());
            k.l(contextCreateDisplayContext, "context.createDisplayCon…lper.getFocusedDisplay())");
            return contextCreateDisplayContext;
        } finally {
            Trace.endSection();
        }
    }

    @Provides
    public final Context provideTaskBarWindowContext(Context context) {
        k.m(context, "context");
        Context contextCreateWindowContext = context.createWindowContext(2019, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…           null\n        )");
        return contextCreateWindowContext;
    }

    @Provides
    public final Context provideWindowContext(Context context) {
        k.m(context, "context");
        Context contextCreateWindowContext = context.createWindowContext(PanelWindow.DEFAULT_TYPE, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…           null\n        )");
        return contextCreateWindowContext;
    }
}
