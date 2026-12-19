package com.google.android.material.timepicker;

import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Checkable;

/* JADX INFO: loaded from: classes.dex */
public final class w implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ GestureDetector f5438e;

    public w(GestureDetector gestureDetector) {
        this.f5438e = gestureDetector;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        if (((Checkable) view).isChecked()) {
            return this.f5438e.onTouchEvent(motionEvent);
        }
        return false;
    }
}
