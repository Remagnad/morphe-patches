package com.honeyspace.gesture.inputconsumer;

import android.content.Context;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.gesture.region.RegionPosition;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class SysUiOverlayInputConsumer extends InputConsumer {
    public static final Companion Companion = new Companion(null);
    private static final String SYSTEM_DIALOG_REASON_GESTURE_NAV = "gestureNav";
    private final String name;
    private final RegionPosition regionPosition;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public SysUiOverlayInputConsumer(@ApplicationContext Context context, RegionPosition regionPosition) {
        k.m(context, "context");
        k.m(regionPosition, "regionPosition");
        this.regionPosition = regionPosition;
        this.name = "SysUiOverlayInputConsumer";
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    public final RegionPosition getRegionPosition() {
        return this.regionPosition;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        k.m(gestureMotionEvent, "event");
        if (gestureMotionEvent instanceof GestureMotionEvent.Swipe) {
            setActivated(true);
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeUp) {
            getSettledAction().onSettledEvent(new SettledEvent.CloseSystemWindowEvent(SYSTEM_DIALOG_REASON_GESTURE_NAV));
        }
    }
}
