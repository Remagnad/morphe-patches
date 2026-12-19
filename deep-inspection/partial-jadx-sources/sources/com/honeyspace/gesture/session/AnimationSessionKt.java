package com.honeyspace.gesture.session;

import android.graphics.PointF;
import android.view.MotionEvent;
import com.honeyspace.gesture.region.RegionPosition;

/* JADX INFO: loaded from: classes.dex */
public final class AnimationSessionKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final PointF displacement(PointF pointF, MotionEvent motionEvent, RegionPosition regionPosition) {
        return regionPosition instanceof RegionPosition.BOTTOM ? new PointF(motionEvent.getX() - pointF.x, motionEvent.getY() - pointF.y) : new PointF(pointF.y - motionEvent.getY(), motionEvent.getX() - pointF.x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MotionEvent obtain(MotionEvent motionEvent, RegionPosition regionPosition) {
        PointF pointF;
        if (regionPosition instanceof RegionPosition.LEFT) {
            pointF = new PointF(motionEvent.getY(), motionEvent.getX());
        } else {
            pointF = regionPosition instanceof RegionPosition.RIGHT ? new PointF(-motionEvent.getY(), motionEvent.getX()) : new PointF(motionEvent.getX(), motionEvent.getY());
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        motionEventObtain.setLocation(pointF.x, pointF.y);
        return motionEventObtain;
    }
}
