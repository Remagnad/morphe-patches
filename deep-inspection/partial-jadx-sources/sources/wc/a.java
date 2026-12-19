package wc;

import android.view.GestureDetector;
import android.view.MotionEvent;
import gi.k;
import um.c;
import vc.d;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends GestureDetector.SimpleOnGestureListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f25003e;

    public a(d dVar) {
        this.f25003e = dVar;
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public final boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f10, float f11) {
        k.m(motionEvent2, "e2");
        if (motionEvent == null) {
            return false;
        }
        Float[] fArr = {Float.valueOf(motionEvent.getX()), Float.valueOf(motionEvent.getY())};
        Float[] fArr2 = {Float.valueOf(motionEvent2.getX()), Float.valueOf(motionEvent2.getY())};
        float fFloatValue = fArr2[0].floatValue() - fArr[0].floatValue();
        float fFloatValue2 = fArr2[1].floatValue() - fArr[1].floatValue();
        boolean z2 = Math.abs(fFloatValue) > Math.abs(fFloatValue2);
        c cVar = this.f25003e;
        if (z2) {
            if (Math.abs(fFloatValue) > 60.0f && Math.abs(f10) > 100.0f) {
                return ((Boolean) cVar.invoke(Integer.valueOf(fFloatValue < 0.0f ? 1 : 2))).booleanValue();
            }
            return false;
        }
        if (fFloatValue2 < 0.0f) {
            return ((Math.abs(fFloatValue2) > 60.0f ? 1 : (Math.abs(fFloatValue2) == 60.0f ? 0 : -1)) > 0 && (Math.abs(f11) > 100.0f ? 1 : (Math.abs(f11) == 100.0f ? 0 : -1)) > 0) && ((Boolean) cVar.invoke(0)).booleanValue();
        }
        return false;
    }
}
