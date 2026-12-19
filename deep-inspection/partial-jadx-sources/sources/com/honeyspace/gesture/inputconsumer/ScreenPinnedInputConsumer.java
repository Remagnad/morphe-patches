package com.honeyspace.gesture.inputconsumer;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.MotionPauseDetector;
import com.honeyspace.gesture.motiondetector.MotionPauseListener;
import com.honeyspace.gesture.region.RegionPosition;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class ScreenPinnedInputConsumer extends InputConsumer implements MotionPauseListener {
    private final PointF downPos;
    private final MotionPauseDetector motionPauseDetector;
    private final int motionPauseMinDisplacement;
    private final String name;
    private final RegionPosition regionPosition;

    public ScreenPinnedInputConsumer(@ApplicationContext Context context, RegionPosition regionPosition) {
        k.m(context, "context");
        k.m(regionPosition, "regionPosition");
        this.regionPosition = regionPosition;
        this.name = "ScreenPinnedInputConsumer";
        this.motionPauseDetector = new MotionPauseDetector(context, true, this, regionPosition instanceof RegionPosition.BOTTOM);
        this.motionPauseMinDisplacement = context.getResources().getDimensionPixelSize(R.dimen.motion_pause_detector_min_displacement);
        this.downPos = new PointF();
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    public final RegionPosition getRegionPosition() {
        return this.regionPosition;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x004e  */
    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onMotionEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            boolean z2 = true;
            if (actionMasked == 1) {
                this.motionPauseDetector.clear();
            } else if (actionMasked == 2) {
                MotionPauseDetector motionPauseDetector = this.motionPauseDetector;
                if (!(this.regionPosition instanceof RegionPosition.BOTTOM) ? Math.abs(this.downPos.x - motionEvent.getX()) >= this.motionPauseMinDisplacement : this.downPos.y - motionEvent.getY() >= this.motionPauseMinDisplacement) {
                    z2 = false;
                }
                motionPauseDetector.setDisallowPause(motionEvent, z2);
                this.motionPauseDetector.addPosition(motionEvent);
            } else if (actionMasked == 3) {
                this.motionPauseDetector.clear();
            }
        } else {
            this.downPos.set(motionEvent.getX(), motionEvent.getY());
        }
        super.onMotionEvent(motionEvent);
    }

    @Override // com.honeyspace.gesture.motiondetector.MotionPauseListener
    public void onMotionPauseChanged(MotionEvent motionEvent, boolean z2) {
        MotionPauseListener.DefaultImpls.onMotionPauseChanged(this, motionEvent, z2);
    }

    @Override // com.honeyspace.gesture.motiondetector.MotionPauseListener
    public void onMotionPauseDetected() {
        setActivated(true);
        getSettledAction().onSettledEvent(new SettledEvent.StopScreenPinningEvent());
    }
}
