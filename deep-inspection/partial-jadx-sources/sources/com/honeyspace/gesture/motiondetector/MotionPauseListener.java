package com.honeyspace.gesture.motiondetector;

import android.view.MotionEvent;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface MotionPauseListener {

    public static final class DefaultImpls {
        public static void onMotionPauseChanged(MotionPauseListener motionPauseListener, MotionEvent motionEvent, boolean z2) {
            k.m(motionEvent, "ev");
        }
    }

    void onMotionPauseChanged(MotionEvent motionEvent, boolean z2);

    void onMotionPauseDetected();
}
