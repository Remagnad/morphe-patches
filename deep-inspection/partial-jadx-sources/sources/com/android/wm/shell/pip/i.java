package com.android.wm.shell.pip;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.Rect;
import android.os.Debug;
import android.util.Log;
import android.view.SurfaceControl;
import android.view.SurfaceSession;

/* JADX INFO: loaded from: classes.dex */
public final class i extends j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f4919b;

    public i(Context context) {
        this.f4919b = context;
        this.f4920a = new SurfaceControl.Builder(new SurfaceSession()).setCallsite("i").setName("PipContentOverlay").setColorLayer().build();
    }

    @Override // com.android.wm.shell.pip.j
    public final void a(SurfaceControl.Transaction transaction, SurfaceControl surfaceControl) {
        Log.d("PipTaskOrganizer", "[PipColorOverlay] attached caller=" + Debug.getCallers(6));
        transaction.show(this.f4920a);
        transaction.setLayer(this.f4920a, Integer.MAX_VALUE);
        SurfaceControl surfaceControl2 = this.f4920a;
        TypedArray typedArrayObtainStyledAttributes = this.f4919b.obtainStyledAttributes(new int[]{R.attr.colorBackground});
        try {
            int color = typedArrayObtainStyledAttributes.getColor(0, 0);
            float[] fArr = {Color.red(color) / 255.0f, Color.green(color) / 255.0f, Color.blue(color) / 255.0f};
            typedArrayObtainStyledAttributes.recycle();
            transaction.setColor(surfaceControl2, fArr);
            transaction.setAlpha(this.f4920a, 0.0f);
            transaction.reparent(this.f4920a, surfaceControl);
            transaction.apply();
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    @Override // com.android.wm.shell.pip.j
    public final void b(float f10, SurfaceControl.Transaction transaction, Rect rect) {
        transaction.setAlpha(this.f4920a, f10 < 0.5f ? 0.0f : (f10 - 0.5f) * 2.0f);
    }
}
