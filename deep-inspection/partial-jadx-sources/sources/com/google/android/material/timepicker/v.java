package com.google.android.material.timepicker;

import android.view.GestureDetector;
import android.view.MotionEvent;

/* JADX INFO: loaded from: classes.dex */
public final class v extends GestureDetector.SimpleOnGestureListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TimePickerView f5437e;

    public v(TimePickerView timePickerView) {
        this.f5437e = timePickerView;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public final boolean onDoubleTap(MotionEvent motionEvent) {
        x xVar = this.f5437e.f5387n;
        if (xVar == null) {
            return false;
        }
        MaterialTimePicker materialTimePicker = (MaterialTimePicker) xVar;
        materialTimePicker.f5378z = 1;
        materialTimePicker.l(materialTimePicker.f5376x);
        s sVar = materialTimePicker.f5367n;
        l lVar = sVar.f5425h;
        sVar.f5428k.setChecked(lVar.f5404l == 12);
        sVar.f5429l.setChecked(lVar.f5404l == 10);
        return true;
    }
}
