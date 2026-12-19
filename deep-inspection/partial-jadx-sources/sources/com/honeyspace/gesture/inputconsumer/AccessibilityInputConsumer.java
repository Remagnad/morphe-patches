package com.honeyspace.gesture.inputconsumer;

import android.content.Context;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.MotionPauseDetector;
import com.honeyspace.gesture.motiondetector.MotionPauseListener;
import com.honeyspace.gesture.region.RegionPosition;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class AccessibilityInputConsumer extends InputConsumer implements MotionPauseListener {
    private int activePointerId;
    private float downY;
    private final boolean isAccessibilityMenuShortcutAvailable;
    private boolean isPaused;
    private final int minFlingVelocity;
    private final int minGestureDistance;
    private final MotionPauseDetector motionPauseDetector;
    private final String name;
    private final RectF region;
    private float totalY;
    private VelocityTracker velocityTracker;

    public AccessibilityInputConsumer(@ApplicationContext Context context, RectF rectF, boolean z2, RegionPosition regionPosition) {
        k.m(context, "context");
        k.m(rectF, "region");
        k.m(regionPosition, "regionPosition");
        this.region = rectF;
        this.isAccessibilityMenuShortcutAvailable = z2;
        this.name = "AccessibilityInputConsumer";
        this.motionPauseDetector = new MotionPauseDetector(context, true, this, regionPosition instanceof RegionPosition.BOTTOM);
        this.velocityTracker = VelocityTracker.obtain();
        this.minGestureDistance = context.getResources().getDimensionPixelSize(R.dimen.accessibility_gesture_min_swipe_distance);
        this.minFlingVelocity = ViewConfiguration.get(context).getScaledMinimumFlingVelocity();
    }

    public final void clear() {
        this.motionPauseDetector.clear();
        VelocityTracker velocityTracker = this.velocityTracker;
        if (velocityTracker != null) {
            velocityTracker.recycle();
        }
        this.velocityTracker = null;
    }

    public final int getActivePointerId() {
        return this.activePointerId;
    }

    public final float getDownY() {
        return this.downY;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    public final RectF getRegion() {
        return this.region;
    }

    public final float getTotalY() {
        return this.totalY;
    }

    public final boolean isPaused() {
        return this.isPaused;
    }

    /* JADX WARN: Code duplicated, block: B:48:0x00e2  */
    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onMotionEvent(MotionEvent motionEvent) {
        int iFindPointerIndex;
        k.m(motionEvent, "event");
        VelocityTracker velocityTracker = this.velocityTracker;
        if (velocityTracker == null) {
            return;
        }
        velocityTracker.addMovement(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1) {
            if (getActivated() && !this.isPaused) {
                this.totalY = (motionEvent.getY() - this.downY) + this.totalY;
                VelocityTracker velocityTracker2 = this.velocityTracker;
                k.j(velocityTracker2);
                velocityTracker2.computeCurrentVelocity(1000);
                if ((-this.totalY) > this.minGestureDistance) {
                    LogTagBuildersKt.info(this, "AccessibilityButtonClick");
                    getSettledAction().onSettledEvent(new SettledEvent.AccessibilityButtonClickedEvent(0));
                } else {
                    VelocityTracker velocityTracker3 = this.velocityTracker;
                    Float fValueOf = velocityTracker3 != null ? Float.valueOf(velocityTracker3.getYVelocity()) : null;
                    k.j(fValueOf);
                    if ((-fValueOf.floatValue()) > this.minFlingVelocity) {
                        LogTagBuildersKt.info(this, "AccessibilityButtonClick");
                        getSettledAction().onSettledEvent(new SettledEvent.AccessibilityButtonClickedEvent(0));
                    }
                }
            }
            clear();
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                clear();
            } else if (actionMasked == 5) {
                int actionIndex = motionEvent.getActionIndex();
                if (!getActivated() && this.region.contains(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex))) {
                    setActivated(true);
                    this.activePointerId = motionEvent.getPointerId(actionIndex);
                    this.downY = motionEvent.getY(actionIndex);
                }
            } else if (actionMasked == 6 && getActivated()) {
                int actionIndex2 = motionEvent.getActionIndex();
                if (motionEvent.getPointerId(actionIndex2) == this.activePointerId) {
                    int i6 = actionIndex2 == 0 ? 1 : 0;
                    this.totalY = (motionEvent.getY(actionIndex2) - this.downY) + this.totalY;
                    this.downY = motionEvent.getY(i6);
                    this.activePointerId = motionEvent.getPointerId(i6);
                }
            }
        } else if (getActivated() && this.isAccessibilityMenuShortcutAvailable && (iFindPointerIndex = motionEvent.findPointerIndex(this.activePointerId)) != -1) {
            this.motionPauseDetector.addPosition(motionEvent, iFindPointerIndex);
        }
        super.onMotionEvent(motionEvent);
    }

    @Override // com.honeyspace.gesture.motiondetector.MotionPauseListener
    public void onMotionPauseChanged(MotionEvent motionEvent, boolean z2) {
        MotionPauseListener.DefaultImpls.onMotionPauseChanged(this, motionEvent, z2);
    }

    @Override // com.honeyspace.gesture.motiondetector.MotionPauseListener
    public void onMotionPauseDetected() {
        if (getActivated() && this.isAccessibilityMenuShortcutAvailable) {
            this.isPaused = true;
            LogTagBuildersKt.info(this, "onMotionPauseDetected, AccessibilityButtonLongClick");
            getSettledAction().onSettledEvent(new SettledEvent.AccessibilityButtonLongClickedEvent());
        }
    }

    public final void setActivePointerId(int i6) {
        this.activePointerId = i6;
    }

    public final void setDownY(float f10) {
        this.downY = f10;
    }

    public final void setPaused(boolean z2) {
        this.isPaused = z2;
    }

    public final void setTotalY(float f10) {
        this.totalY = f10;
    }
}
