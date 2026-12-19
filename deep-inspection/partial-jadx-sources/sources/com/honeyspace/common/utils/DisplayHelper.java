package com.honeyspace.common.utils;

import android.app.ActivityOptions;
import android.content.Context;
import android.hardware.display.DisplayManager;
import android.view.Display;
import com.android.systemui.shared.system.WindowManagerWrapper;
import com.honeyspace.common.log.LogTag;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.d;
import nm.j;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class DisplayHelper implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String DISPLAY_CATEGORY_DESKTOP = "com.samsung.android.hardware.display.category.DESKTOP";
    private static final int INVALID_DISPLAY_ID = -1;
    private final Context context;
    private final Flow<DisplayConnectInfo> displayEvent;
    private final d displayManager$delegate;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class DisplayConnectInfo {
        private final int displayId;
        private final Event event;

        public DisplayConnectInfo(int i6, Event event) {
            k.m(event, "event");
            this.displayId = i6;
            this.event = event;
        }

        public static /* synthetic */ DisplayConnectInfo copy$default(DisplayConnectInfo displayConnectInfo, int i6, Event event, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = displayConnectInfo.displayId;
            }
            if ((i10 & 2) != 0) {
                event = displayConnectInfo.event;
            }
            return displayConnectInfo.copy(i6, event);
        }

        public final int component1() {
            return this.displayId;
        }

        public final Event component2() {
            return this.event;
        }

        public final DisplayConnectInfo copy(int i6, Event event) {
            k.m(event, "event");
            return new DisplayConnectInfo(i6, event);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof DisplayConnectInfo)) {
                return false;
            }
            DisplayConnectInfo displayConnectInfo = (DisplayConnectInfo) obj;
            return this.displayId == displayConnectInfo.displayId && this.event == displayConnectInfo.event;
        }

        public final int getDisplayId() {
            return this.displayId;
        }

        public final Event getEvent() {
            return this.event;
        }

        public int hashCode() {
            return this.event.hashCode() + (Integer.hashCode(this.displayId) * 31);
        }

        public String toString() {
            return "DisplayConnectInfo(displayId=" + this.displayId + ", event=" + this.event + ")";
        }
    }

    public enum Event {
        ADD,
        REMOVE,
        CHANGE
    }

    @Inject
    public DisplayHelper(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "DisplayHelper";
        this.displayManager$delegate = k.G(new DisplayHelper$displayManager$2(this));
        this.displayEvent = FlowKt.callbackFlow(new DisplayHelper$displayEvent$1(this, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final DisplayManager getDisplayManager() {
        return (DisplayManager) this.displayManager$delegate.getValue();
    }

    private final Display requireClassicDeXDisplay() {
        Display classicDexDisplay = getClassicDexDisplay();
        if (classicDexDisplay != null) {
            return classicDexDisplay;
        }
        throw new IllegalStateException("Cannot resolve DeX Display".toString());
    }

    public final Display getBuiltInDisplay() {
        Display display = getDisplayManager().getDisplay(0);
        k.l(display, "displayManager.getDisplay(Display.DEFAULT_DISPLAY)");
        return display;
    }

    public final ActivityOptions getClassicDexActivityOptions() {
        Display classicDexDisplay;
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        if (activityOptionsMakeBasic.getLaunchDisplayId() == -1 && (classicDexDisplay = getClassicDexDisplay()) != null) {
            activityOptionsMakeBasic.setLaunchDisplayId(classicDexDisplay.getDisplayId());
        }
        return activityOptionsMakeBasic;
    }

    public final Display getClassicDexDisplay() {
        Display[] displays = getDisplayManager().getDisplays(DISPLAY_CATEGORY_DESKTOP);
        k.l(displays, "displayManager.getDispla…DISPLAY_CATEGORY_DESKTOP)");
        return (Display) j.g1(displays);
    }

    public final Context getContext() {
        return this.context;
    }

    public final Flow<DisplayConnectInfo> getDisplayEvent() {
        return this.displayEvent;
    }

    public final Display getFocusedDisplay() {
        if (!isClassicDeXDisplayId(WindowManagerWrapper.getInstance().getFocusedDisplayId())) {
            return getBuiltInDisplay();
        }
        Display classicDexDisplay = getClassicDexDisplay();
        if (classicDexDisplay != null) {
            return classicDexDisplay;
        }
        throw new IllegalStateException("Required value was null.".toString());
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isClassicDeXDisplayId(int i6) {
        Display classicDexDisplay = getClassicDexDisplay();
        return classicDexDisplay != null && i6 == classicDexDisplay.getDisplayId();
    }

    public final boolean isDefaultDisplayOff(Context context) {
        k.m(context, "context");
        return getDisplayManager().getDisplay(0) != null && getDisplayManager().getDisplay(0).getState() == 1;
    }

    public final int requireClassicDexDisplayId() {
        return requireClassicDeXDisplay().getDisplayId();
    }
}
