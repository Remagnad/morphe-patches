package com.honeyspace.gesture.extradisplaygesture;

import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import gi.k;
import kotlin.jvm.internal.j;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public /* synthetic */ class ExtraDisplayInputHandler$gestureMotionDetector$1 extends j implements c {
    public ExtraDisplayInputHandler$gestureMotionDetector$1(Object obj) {
        super(1, obj, ExtraDisplayInputHandler.class, "onGestureMotionEvent", "onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V");
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((GestureMotionEvent) obj);
        return n.f17980a;
    }

    public final void invoke(GestureMotionEvent gestureMotionEvent) {
        k.m(gestureMotionEvent, "p0");
        ((ExtraDisplayInputHandler) this.receiver).onGestureMotionEvent(gestureMotionEvent);
    }
}
