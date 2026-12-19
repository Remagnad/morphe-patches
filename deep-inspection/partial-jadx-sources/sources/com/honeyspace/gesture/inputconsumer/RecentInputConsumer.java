package com.honeyspace.gesture.inputconsumer;

import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.utils.Vibrator;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class RecentInputConsumer extends InputConsumer {
    private Runnable injectKey;
    private final String name;
    private final RegionManager regionManager;
    private final Vibrator vibrator;

    @Inject
    public RecentInputConsumer(RegionManager regionManager, Vibrator vibrator) {
        k.m(regionManager, "regionManager");
        k.m(vibrator, "vibrator");
        this.regionManager = regionManager;
        this.vibrator = vibrator;
        this.name = "RecentInputConsumer";
        this.injectKey = new androidx.activity.b(17, this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void injectKey$lambda$0(RecentInputConsumer recentInputConsumer) {
        k.m(recentInputConsumer, "this$0");
        recentInputConsumer.injectKey = null;
        recentInputConsumer.getSettledAction().onSettledEvent(new SettledEvent.KeyPressEvent(187, 0));
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        Runnable runnable;
        k.m(gestureMotionEvent, "event");
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeUp) {
            this.vibrator.vibrate(Vibrator.Companion.getVIBRATION_COMMON_W());
            setActivated(true);
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionDrag) {
            isNoGestureRegion(((GestureMotionEvent.ActionDrag) gestureMotionEvent).getEvent(), RegionManager.RegionType.RECENT, this.regionManager);
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionUp) {
            if (!getActivated() || getDelegateActivated() || isNoGestureRegion(((GestureMotionEvent.ActionUp) gestureMotionEvent).getEvent(), RegionManager.RegionType.RECENT, this.regionManager) || (runnable = this.injectKey) == null) {
                return;
            }
            runnable.run();
            return;
        }
        if (!(gestureMotionEvent instanceof GestureMotionEvent.FlingUp) || getActivated() || getDelegateActivated()) {
            return;
        }
        setActivated(true);
        Runnable runnable2 = this.injectKey;
        if (runnable2 != null) {
            runnable2.run();
        }
    }
}
