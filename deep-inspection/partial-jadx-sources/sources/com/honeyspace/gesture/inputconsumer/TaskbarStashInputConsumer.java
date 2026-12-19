package com.honeyspace.gesture.inputconsumer;

import android.content.Context;
import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.MotionEvent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.SearcleData;
import com.honeyspace.gesture.utils.Vibrator;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class TaskbarStashInputConsumer extends InputConsumer {
    private final GestureDetector gestureDetector;
    private final TaskbarStashInputConsumer$listener$1 listener;
    private final String name;
    private final TaskbarController taskbarController;
    private final Vibrator vibrator;

    /* JADX WARN: Type inference failed for: r3v2, types: [android.view.GestureDetector$OnGestureListener, com.honeyspace.gesture.inputconsumer.TaskbarStashInputConsumer$listener$1] */
    public TaskbarStashInputConsumer(Context context, TaskbarController taskbarController, Vibrator vibrator) {
        k.m(context, "context");
        k.m(taskbarController, "taskbarController");
        k.m(vibrator, "vibrator");
        this.taskbarController = taskbarController;
        this.vibrator = vibrator;
        this.name = "TaskbarStashInputConsumer";
        ?? r10 = new GestureDetector.SimpleOnGestureListener() { // from class: com.honeyspace.gesture.inputconsumer.TaskbarStashInputConsumer$listener$1
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public void onLongPress(MotionEvent motionEvent) {
                k.m(motionEvent, "e");
                if (this.this$0.getCancelByActivated()) {
                    LogTagBuildersKt.info(this.this$0, "skip unstash - cancel by activated");
                    return;
                }
                if (this.this$0.canStartSearcle(motionEvent.getRawX())) {
                    LogTagBuildersKt.info(this.this$0, "skip unstash - searcle region");
                    return;
                }
                this.this$0.setActivated(true);
                LogTagBuildersKt.info(this.this$0, "unstash taskbar");
                this.this$0.vibrator.vibrate(Vibrator.Companion.getVIBRATION_COMMON_V());
                this.this$0.taskbarController.unStash();
            }
        };
        this.listener = r10;
        this.gestureDetector = new GestureDetector(context, (GestureDetector.OnGestureListener) r10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean canStartSearcle(float f10) {
        RectF value = SearcleData.Companion.getRegion().getValue();
        if (this.taskbarController.getSearcleAvailable()) {
            return (f10 > value.right ? 1 : (f10 == value.right ? 0 : -1)) <= 0 && (value.left > f10 ? 1 : (value.left == f10 ? 0 : -1)) <= 0;
        }
        return false;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onMotionEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        this.gestureDetector.onTouchEvent(motionEvent);
    }
}
