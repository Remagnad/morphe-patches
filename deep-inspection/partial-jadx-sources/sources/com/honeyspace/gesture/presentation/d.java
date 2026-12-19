package com.honeyspace.gesture.presentation;

import android.view.MotionEvent;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6229e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ GestureTaskListView f6230h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f6231i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ MotionEvent f6232j;

    public /* synthetic */ d(GestureTaskListView gestureTaskListView, float f10, MotionEvent motionEvent, int i6) {
        this.f6229e = i6;
        this.f6230h = gestureTaskListView;
        this.f6231i = f10;
        this.f6232j = motionEvent;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6229e;
        GestureTaskListView gestureTaskListView = this.f6230h;
        MotionEvent motionEvent = this.f6232j;
        float f10 = this.f6231i;
        switch (i6) {
            case 0:
                GestureTaskListView.onStartQuickSwitchLaunchTask$lambda$12(gestureTaskListView, f10, motionEvent);
                break;
            default:
                GestureTaskListView.onStartQuickSwitchLaunchTask$lambda$12$lambda$11(gestureTaskListView, f10, motionEvent);
                break;
        }
    }
}
