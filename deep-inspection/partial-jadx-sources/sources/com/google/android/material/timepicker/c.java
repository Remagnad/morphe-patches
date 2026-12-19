package com.google.android.material.timepicker;

import android.os.Bundle;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import androidx.recyclerview.widget.y0;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class c extends y0.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ClockFaceView f5390e;

    public c(ClockFaceView clockFaceView) {
        this.f5390e = clockFaceView;
    }

    @Override // y0.c
    public final void onInitializeAccessibilityNodeInfo(View view, z0.g gVar) {
        super.onInitializeAccessibilityNodeInfo(view, gVar);
        int iIntValue = ((Integer) view.getTag(R.id.material_value_index)).intValue();
        if (iIntValue > 0) {
            gVar.f26202a.setTraversalAfter((View) this.f5390e.f5333m.get(iIntValue - 1));
        }
        gVar.j(y0.d(0, 1, iIntValue, 1, view.isSelected()));
        gVar.i(true);
        gVar.b(z0.f.f26190e);
    }

    @Override // y0.c
    public final boolean performAccessibilityAction(View view, int i6, Bundle bundle) {
        if (i6 != 16) {
            return super.performAccessibilityAction(view, i6, bundle);
        }
        long jUptimeMillis = SystemClock.uptimeMillis();
        float x2 = view.getX() + (view.getWidth() / 2.0f);
        float height = (view.getHeight() / 2.0f) + view.getY();
        ClockFaceView clockFaceView = this.f5390e;
        clockFaceView.f5330j.onTouchEvent(MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 0, x2, height, 0));
        clockFaceView.f5330j.onTouchEvent(MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 1, x2, height, 0));
        return true;
    }
}
