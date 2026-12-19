package com.honeyspace.ui.common.gesture;

import android.view.MotionEvent;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes2.dex */
public interface GestureTouchEventTracker {
    Flow<MotionEvent> getEventForHomeInGestureTransition();

    Flow<MotionEvent> getEventForRecentInGestureArea();

    Flow<MotionEvent> getEventForRecentInGestureTransition();
}
